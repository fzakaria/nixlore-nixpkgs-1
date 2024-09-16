From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/users: use new assertions/warnings format
Date: Mon, 16 Sep 2024 18:52:24 +0000
Message-ID: <342372.patch.651fd78b6f6c@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/651fd78b6f6c7a6abcca9f4720ade3f641bf9348
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 302 +++++++++++++-------------
 1 file changed, 149 insertions(+), 153 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c92872d26775..39e3d8d894dc 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -19,6 +19,7 @@ let
     flatten
     flip
     foldr
+    genAttrs
     generators
     getAttr
     hasAttr
@@ -26,6 +27,7 @@ let
     length
     listToAttrs
     literalExpression
+    mapAttrs
     mapAttrs'
     mapAttrsToList
     match
@@ -624,11 +626,6 @@ let
   sdInitrdGidsAreUnique = idsAreUnique (filterAttrs (
     n: g: g.gid != null
   ) config.boot.initrd.systemd.groups) "gid";
-  groupNames = lib.mapAttrsToList (n: g: g.name) cfg.groups;
-  usersWithoutExistingGroup = lib.filterAttrs (
-    n: u: u.group != "" && !lib.elem u.group groupNames
-  ) cfg.users;
-  usersWithNullShells = attrNames (filterAttrs (name: cfg: cfg.shell == null) cfg.users);
 
   spec = pkgs.writeText "users-groups.json" (
     builtins.toJSON {
@@ -1042,39 +1039,30 @@ in
         };
       };
 
-      assertions = [
-        {
+      assertions.boot.initrd.systemd.users = flip mapAttrs config.boot.initrd.systemd.users (
+        name: user: {
+          noCryptsetupAskpass = {
+            assertion = config.boot.initrd.systemd.enable -> (baseNameOf user.shell != "cryptsetup-askpass");
+            message = ''
+              cryptsetup-askpass is not available in systemd stage 1. Please remove it from: boot.initrd.systemd.users.${name}.shell
+
+              Use `systemctl default` instead; see the NixOS 26.05 release notes for details. If you want to continue restricting the command for SSH login, you can use `command="systemctl default"` in SSH authorized keys instead; see `sshd(8)`.
+            '';
+          };
+        }
+      );
+
+      assertions.users = {
+        uidsGidsUnique = {
           assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
           message = "UIDs and GIDs must be unique!";
-        }
-        {
+        };
+        systemdInitrdUidsGidsUnique = {
           assertion = !cfg.enforceIdUniqueness || (sdInitrdUidsAreUnique && sdInitrdGidsAreUnique);
           message = "systemd initrd UIDs and GIDs must be unique!";
-        }
-        {
-          assertion = usersWithoutExistingGroup == { };
-          message =
-            let
-              errUsers = lib.attrNames usersWithoutExistingGroup;
-              missingGroups = lib.unique (lib.mapAttrsToList (n: u: u.group) usersWithoutExistingGroup);
-              mkConfigHint = group: "users.groups.${group} = {};";
-            in
-            ''
-              The following users have a primary group that is undefined: ${lib.concatStringsSep " " errUsers}
-              Hint: Add this to your NixOS configuration:
-                ${lib.concatStringsSep "\n  " (map mkConfigHint missingGroups)}
-            '';
-        }
-        {
-          assertion = !cfg.mutableUsers -> length usersWithNullShells == 0;
-          message = ''
-            users.mutableUsers = false has been set,
-            but found users that have their shell set to null.
-            If you wish to disable login, set their shell to pkgs.shadow (the default).
-            Misconfigured users: ${lib.concatStringsSep " " usersWithNullShells}
-          '';
-        }
-        {
+        };
+
+        noLockout = {
           # If mutableUsers is false, to prevent users creating a
           # configuration that locks them out of the system, ensure that
           # there is at least one "privileged" account that has a
@@ -1113,23 +1101,20 @@ in
             However you are most probably better off by setting users.mutableUsers = true; and
             manually running passwd root to set the root password.
           '';
-        }
-      ]
-      ++ flip mapAttrsToList config.boot.initrd.systemd.users (
-        name: user: {
-          assertion = config.boot.initrd.systemd.enable -> (baseNameOf user.shell != "cryptsetup-askpass");
-          message = ''
-            cryptsetup-askpass is not available in systemd stage 1. Please remove it from: boot.initrd.systemd.users.${name}.shell
+        };
 
-            Use `systemctl default` instead; see the NixOS 26.05 release notes for details. If you want to continue restricting the command for SSH login, you can use `command="systemctl default"` in SSH authorized keys instead; see `sshd(8)`.
-          '';
-        }
-      )
-      ++ flatten (
-        flip mapAttrsToList cfg.users (
-          name: user:
-          [
-            (
+        users = flip mapAttrs cfg.users (
+          name: user: {
+            declarativeUserNoNullShell = {
+              assertion = !cfg.mutableUsers -> user.shell != null;
+              message = ''
+                users.mutableUsers = false has been set,
+                but user '${name}' have their shell set to null.
+                If you wish to disable login, set their shell to pkgs.shadow (the default).
+              '';
+            };
+
+            validUsername =
               let
                 # Things fail in various ways with especially non-ascii usernames.
                 # This regex mirrors the one from shadow's is_valid_name:
@@ -1142,37 +1127,39 @@ in
               {
                 assertion = builtins.match nameRegex user.name != null;
                 message = "The username \"${user.name}\" is not valid, it does not match the regex \"${nameRegex}\".";
-              }
-            )
-            {
+              };
+
+            noColonInHashedPassword = {
               assertion = (user.hashedPassword != null) -> (match ".*:.*" user.hashedPassword == null);
               message = ''
                 The password hash of user "${user.name}" contains a ":" character.
                 This is invalid and would break the login system because the fields
                 of /etc/shadow (file where hashes are stored) are colon-separated.
-                Please check the value of option `users.users."${user.name}".hashedPassword`.'';
-            }
-            {
+                Please check the value of option `users.users."${user.name}".hashedPassword`.
+              '';
+            };
+
+            normalUserUIDBelow1000 = {
               assertion = user.isNormalUser && user.uid != null -> user.uid >= 1000;
               message = ''
                 A user cannot have a users.users.${user.name}.uid set below 1000 and set users.users.${user.name}.isNormalUser.
                 Either users.users.${user.name}.isSystemUser must be set to true instead of users.users.${user.name}.isNormalUser
                 or users.users.${user.name}.uid must be changed to 1000 or above.
               '';
-            }
-            {
+            };
+
+            userKindDefined = {
               assertion =
                 let
-                  # we do an extra check on isNormalUser here, to not trigger this assertion when isNormalUser is set and uid to < 1000
-                  isEffectivelySystemUser =
-                    user.isSystemUser || (user.uid != null && user.uid < 1000 && !user.isNormalUser);
+                  isEffectivelySystemUser = user.isSystemUser || (user.uid != null && user.uid < 1000);
                 in
                 xor isEffectivelySystemUser user.isNormalUser;
               message = ''
                 Exactly one of users.users.${user.name}.isSystemUser and users.users.${user.name}.isNormalUser must be set.
               '';
-            }
-            {
+            };
+
+            userHasPrimaryGroup = {
               assertion = user.group != "";
               message = ''
                 users.users.${user.name}.group is unset. This used to default to
@@ -1181,8 +1168,19 @@ in
                 users.users.${user.name}.group = "${user.name}";
                 users.groups.${user.name} = {};
               '';
-            }
-            {
+            };
+
+            userPrimaryGroupExists = {
+              assertion = cfg.groups ? ${user.group};
+              message = ''
+                users.users.${user.name}.group is set to "${user.group}", but this group is not defined.
+
+                Hint: Add this to your NixOS configuration:
+                  "users.groups.${user.group} = {};";
+              '';
+            };
+
+            onlyLingerWhenLingeringEnabled = {
               assertion = user.linger != null -> cfg.manageLingering;
               message = ''
                 users.manageLingering is set to false, but
@@ -1197,78 +1195,79 @@ in
                 This is the default setting provided system.stateVersion is at
                 least "25.11".
               '';
-            }
-          ]
-          ++ (map
-            (shell: {
-              assertion =
-                !user.ignoreShellProgramCheck
-                -> (user.shell == pkgs.${shell})
-                -> (config.programs.${shell}.enable == true);
+            };
+
+            shells =
+              genAttrs
+                [
+                  "fish"
+                  "xonsh"
+                  "zsh"
+                ]
+                (shell: {
+                  assertion =
+                    !user.ignoreShellProgramCheck
+                    -> (user.shell == pkgs.${shell})
+                    -> (config.programs.${shell}.enable == true);
+                  message = ''
+                    users.users.${user.name}.shell is set to ${shell}, but
+                    programs.${shell}.enable is not true. This will cause the ${shell}
+                    shell to lack the basic nix directories in its PATH and might make
+                    logging in as that user impossible. You can fix it with:
+                    programs.${shell}.enable = true;
+
+                    If you know what you're doing and you are fine with the behavior,
+                    set users.users.${user.name}.ignoreShellProgramCheck = true;
+                    instead.
+                  '';
+                });
+          }
+        );
+      };
+
+      warnings.users.users = flip mapAttrs cfg.users (
+        name: user: {
+          ambiguousPasswordConfiguration =
+            let
+              unambiguousPasswordConfiguration =
+                1 >= length (
+                  filter (x: x != null) (
+                    [
+                      user.hashedPassword
+                      user.hashedPasswordFile
+                      user.password
+                    ]
+                    ++ optionals cfg.mutableUsers [
+                      # For immutable users, initialHashedPassword is set to hashedPassword,
+                      # so using these options would always trigger the assertion.
+                      user.initialHashedPassword
+                      user.initialPassword
+                    ]
+                  )
+                );
+            in
+            {
+              condition = !unambiguousPasswordConfiguration;
               message = ''
-                users.users.${user.name}.shell is set to ${shell}, but
-                programs.${shell}.enable is not true. This will cause the ${shell}
-                shell to lack the basic nix directories in its PATH and might make
-                logging in as that user impossible. You can fix it with:
-                programs.${shell}.enable = true;
-
-                If you know what you're doing and you are fine with the behavior,
-                set users.users.${user.name}.ignoreShellProgramCheck = true;
-                instead.
+                The user '${user.name}' has multiple of the options
+                `hashedPassword`, `password`, `hashedPasswordFile`, `initialPassword`
+                & `initialHashedPassword` set to a non-null value.
+                The options silently discard others by the order of precedence
+                given above which can lead to surprising results. To resolve this warning,
+                set at most one of the options above to a non-`null` value.
               '';
-            })
-            [
-              "fish"
-              "xonsh"
-              "zsh"
-            ]
-          )
-        )
-      );
+            };
 
-      warnings =
-        flip concatMap (attrValues cfg.users) (
-          user:
-          let
-            passwordOptions = [
-              "hashedPassword"
-              "hashedPasswordFile"
-              "password"
-            ]
-            ++ optionals cfg.mutableUsers [
-              # For immutable users, initialHashedPassword is set to hashedPassword,
-              # so using these options would always trigger the assertion.
-              "initialHashedPassword"
-              "initialPassword"
-            ];
-            unambiguousPasswordConfiguration =
-              1 >= length (filter (x: x != null) (map (flip getAttr user) passwordOptions));
-          in
-          optional (!unambiguousPasswordConfiguration) ''
-            The user '${user.name}' has multiple of the options
-            `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
-            & `hashedPasswordFile` set to a non-null value.
-
-            ${multiplePasswordsWarning}
-            ${overrideOrderText cfg.mutableUsers}
-            The values of these options are:
-            ${concatMapStringsSep "\n" (
-              value: "* users.users.\"${user.name}\".${value}: ${generators.toPretty { } user.${value}}"
-            ) passwordOptions}
-          ''
-        )
-        ++ filter (x: x != null) (
-          flip mapAttrsToList cfg.users (
-            _: user:
-            # This regex matches a subset of the Modular Crypto Format (MCF)[1]
-            # informal standard. Since this depends largely on the OS or the
-            # specific implementation of crypt(3) we only support the (sane)
-            # schemes implemented by glibc and BSDs. In particular the original
-            # DES hash is excluded since, having no structure, it would validate
-            # common mistakes like typing the plaintext password.
-            #
-            # [1]: https://en.wikipedia.org/wiki/Crypt_(C)
+          invalidPasswordHash =
             let
+              # This regex matches a subset of the Modular Crypto Format (MCF)[1]
+              # informal standard. Since this depends largely on the OS or the
+              # specific implementation of crypt(3) we only support the (sane)
+              # schemes implemented by glibc and BSDs. In particular the original
+              # DES hash is excluded since, having no structure, it would validate
+              # common mistakes like typing the plaintext password.
+              #
+              # [1]: https://en.wikipedia.org/wiki/Crypt_(C)
               sep = "\\$";
               base64 = "[a-zA-Z0-9./]+";
               id = cryptSchemeIdPatternGroup;
@@ -1279,29 +1278,26 @@ in
               content = "${base64}${sep}${base64}(${sep}${base64})?";
               mcf = "^${sep}${scheme}${sep}${content}$";
             in
-            if
-              (
+            {
+              condition =
                 allowsLogin user.hashedPassword
                 && user.hashedPassword != "" # login without password
-                && match mcf user.hashedPassword == null
-              )
-            then
-              ''
+                && match mcf user.hashedPassword == null;
+              message = ''
                 The password hash of user "${user.name}" may be invalid. You must set a
                 valid hash or the user will be locked out of their account. Please
-                check the value of option `users.users."${user.name}".hashedPassword`.''
-            else
-              null
-          )
-          ++ flip mapAttrsToList cfg.users (
-            name: user:
-            if user.passwordFile != null then
-              ''The option `users.users."${name}".passwordFile' has been renamed ''
-              + ''to `users.users."${name}".hashedPasswordFile'.''
-            else
-              null
-          )
-        );
-    };
+                check the value of option `users.users."${user.name}".hashedPassword`.
+              '';
+            };
 
+          passwordFileDeprecation = {
+            condition = user.passwordFile != null;
+            message = ''
+              The option `users.users."${user.name}".passwordFile' has been renamed
+              to `users.users."${user.name}".hashedPasswordFile'.
+            '';
+          };
+        }
+      );
+    };
 }
