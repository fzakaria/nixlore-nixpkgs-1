From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Wed, 03 Jan 2024 15:43:14 +0000
Message-ID: <271324.rc1440600378@nixpkgs.nixlore.dev>
In-Reply-To: <271324.patch.147cc4061eed@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev> <271324.patch.147cc4061eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#discussion_r1440600378
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sourcehut/git.nix b/nixos/tests/sourcehut/git.nix
> @@ -0,0 +1,98 @@
> [...]
> +             IdentityFile = ~/.ssh/id_rsa
> +      '';
> +    in
> +    ''
> +      start_all()
> +      machine.wait_for_unit("multi-user.target")
> +      # For some reason, OpenSSH fails to start on boot with code 226/NAMESPACE
> +      machine.systemctl("start sshd.service")

```suggestion
```

This actually broke the testsuite completely for me, as the failed ssh service caused the test VM to abort. Also, this shouldn't make it into the testsuite anyway, IMO.

It seems to happen if `/var/lib/sourcehut/gitsrht/repos` (or whatever path the user configured through `services.sourcehut.settings."git.sr.ht".repos`) does not exist when ssh is started, thus it cannot be mounted into the service namespace.

This could (or rather: should?) be solved by ensuring the directory exists, by using `systemd.tmpfiles`. I did the changes locally and it fixes the issue, at least I could not reproduce it anymore. The full diff of my changes:

```diff
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index aa803d3bb693..f002635d0bb3 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -790,13 +790,21 @@ in
         '';
       };
       systemd.tmpfiles.settings."10-sourcehut-gitsrht" = mkIf cfg.git.enable (
-        builtins.listToAttrs (map (name: {
-          name = "/var/log/sourcehut/gitsrht-${name}";
-          value.f = {
-            inherit (cfg.git) user group;
-            mode = "0644";
-          };
-        }) [ "keys" "shell" "update-hook" ])
+        mkMerge [
+          (builtins.listToAttrs (map (name: {
+            name = "/var/log/sourcehut/gitsrht-${name}";
+            value.f = {
+              inherit (cfg.git) user group;
+              mode = "0644";
+            };
+          }) [ "keys" "shell" "update-hook" ]))
+          {
+            ${cfg.settings."git.sr.ht".repos}.d = {
+              inherit (cfg.git) user group;
+              mode = "0644";
+            };
+          }
+        ]
       );
       systemd.services.sshd = {
         preStart = mkIf cfg.hg.enable ''
diff --git a/nixos/tests/sourcehut/git.nix b/nixos/tests/sourcehut/git.nix
index cb3ca57ddf62..ed184d5d5518 100644
--- a/nixos/tests/sourcehut/git.nix
+++ b/nixos/tests/sourcehut/git.nix
@@ -49,8 +49,6 @@ in
     ''
       start_all()
       machine.wait_for_unit("multi-user.target")
-      # For some reason, OpenSSH fails to start on boot with code 226/NAMESPACE
-      machine.systemctl("start sshd.service")
       machine.wait_for_unit("sshd.service")

       with subtest("Check whether meta comes up"):
```
