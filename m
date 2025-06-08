From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/system-path: allow users to override priority for `requiredPackages`
Date: Sun, 08 Jun 2025 19:03:36 +0000
Message-ID: <415090.patch.c13db1529a31@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090/commits/c13db1529a31d203a04bf244a59049ffb715ced3
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, we reduce the priority of `requiredPackages` by default
to ensure that said packages are installed in the system. This opens up
the possibility of a binary being used from an unintentional package.

I noticed this with the `xz` and the `rpi-imager` package so I will
explain with that as an example.

- The `xz` package has not set a priority using the `meta.priority`
  attribute. Given that it is in the `requiredPackages` list of
  packages, the `map` function assigns it the priority of 8 because
  `lib.meta.defaultPriority` is 5 and then a value of 3 is added to it
  for safe measure. Making it a priority of 8 using `lib.setPrio`.

- The `rpi-imager` package, like `xz` does not have a priority set
  either. But, when it is included in the `paths` attribute of
  `pkgs.buildEnv` function, if no priority is set, a default priority is
  provided to it of the value of `lib.meta.defaultPriority`[0]. Now
  making the priority value of `rpi-imager` 5.

This means, if there were ever to be a conflict of paths between
`rpi-imager` and `xz`, `rpi-imager` would have a higher priority.

And, given that both packages provide a binary called `xz` under
`${pkg}/bin`, this does indeed create a path collision for `sw/bin/xz`
between the `xz` and `rpi-imager` packages.

This is just one instance of such an error that I only happened to
notice because of a guide I was writing. To me, this behaviour was
unintentional and this commit adds a way for like minded individuals to
override the priority value assigned to `requiredPackages`, instead of
yak shaving if the priority value for `requiredPackages` should be
higher or lower.

[0]: https://github.com/NixOS/nixpkgs/blob/a8f509677f4a392d75b21b72de4bc74d52b177fb/pkgs/build-support/buildenv/default.nix#L83
---
 nixos/modules/config/system-path.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 42e40e2af5e4..aea9e590657d 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -9,7 +9,13 @@
 let
 
   requiredPackages =
-    map (pkg: lib.setPrio ((pkg.meta.priority or lib.meta.defaultPriority) + 3) pkg)
+    map
+      (
+        pkg:
+        lib.setPrio (
+          (pkg.meta.priority or lib.meta.defaultPriority) + config.environment.requiredPackagesPriorityOffset
+        ) pkg
+      )
       [
         pkgs.acl
         pkgs.attr
@@ -80,6 +86,20 @@ in
         '';
       };
 
+      requiredPackagesPriorityOffset = lib.mkOption {
+        type = lib.types.int;
+        default = 3;
+        example = lib.literalExpression "-5";
+        description = ''
+          Override the priority of base system packages that are
+          required in a NixOS System by setting an offset.
+
+          The priority is inverse to the value. Meaning, a lower
+          offset (-5) results in a higher priority for package. And
+          a higher offset (5) results in a lower priority for package.
+        '';
+      };
+
       defaultPackages = lib.mkOption {
         type = lib.types.listOf lib.types.package;
         default = defaultPackages;
