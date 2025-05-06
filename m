From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: document the --transfer-mode changes
Date: Tue, 06 May 2025 23:51:20 +0000
Message-ID: <404789.patch.0fe6f4481c1d@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789/commits/0fe6f4481c1dcd2643a31bd7413dd29ac116f933
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md    | 10 +++----
 .../ni/nixos-rebuild-ng/nixos-rebuild.8.scd   | 29 +++++++++++++++++++
 2 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index bcbadeee301b..44f1befe338f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -89,13 +89,11 @@ not possible to fix, please open an issue and we can discuss a solution.
   your password wrong, it will fail during activation (this can be improved
   though)
 - When `--build-host` and `--target-host` are used together, we will use `nix
-  copy` (or 2 `nix-copy-closure` if you're using Nix <2.18) instead of SSH'ing
-  to build host and using `nix-copy-closure --to target-host`. The reason for
-  this is documented in PR
+  copy` (or 2 `nix-copy-closure` if you're using Nix <2.18) by default instead
+  of SSH'ing to build host and using `nix-copy-closure --to target-host`. The
+  reason for this is documented in PR
   [#364698](https://github.com/NixOS/nixpkgs/pull/364698). If you do need the
-  previous behavior, you can simulate it using `ssh build-host --
-  nixos-rebuild-ng switch --target-host target-host`. If that is not the case,
-  please open an issue
+  previous behavior, you can use `--transfer-mode=bastion`
 - We do some additional validation of flags, like exiting with an error when
   `--build-host` or `--target-host` is used with `repl`, since the user could
   assume that the `repl` would be run remotely while it always run the local
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
index 0d4c88e5def5..199d97d90d7d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
@@ -25,6 +25,7 @@ _nixos-rebuild_ \[--verbose] [--max-jobs MAX_JOBS] [--cores CORES] [--log-format
 	\[--specialisation SPECIALISATION] [--rollback] [--upgrade] [--upgrade-all] [--json] [--ask-sudo-password] [--sudo] [--no-reexec]++
 	\[--image-variant VARIANT]++
 	\[--build-host BUILD_HOST] [--target-host TARGET_HOST]++
+	\[--transfer-mode {default,nix23,bastion}]++
 	\[{switch,boot,test,build,edit,repl,dry-build,dry-run,dry-activate,build-image,build-vm,build-vm-with-bootloader,list-generations}]
 
 # DESCRIPTION
@@ -249,6 +250,34 @@ It must be one of the following:
 	target host. Hence the _nixpkgs.crossSystem_ setting has to match the
 	target platform or else activation will fail.
 
+*--transfer-mode* {default,nix23,bastion}
+	When *--build-host* and *--target-host* are used together, we need to
+	transfer the built closure from build host to target host for
+	activation. There are multiple strategies that can be used, and this
+	option allow selection of which mode you want to use.
+
+	- _default_: will use `nix copy --from <build_host> --to
+	  <target_host>`. Generally the most reliable method and works as long
+	  the localhost can access both build and target host, hence being the
+	  default if Nix >=2.18 is being used.
+
+	- _nix23_: will use `nix-copy-closure --from <build_host>` and
+	  `nix-copy-closure --to <target_host>`, so it first copies the built
+	  closure to the localhost and then copies it to target. Uses twice the
+	  bandwidth and needs enough storage in localhost to store the
+	  intermediate build, but works in Nix 2.3+. This is also the default
+	  mode if `nixos-rebuild-ng` is build with a version of Nix <2.18. This
+	  mode may be removed in future.
+
+	- _bastion_: will SSH to the build host and run `nix-copy-closure --to
+	  <target_host>`. Generally the most efficient method since it doesn't
+	  depend in the localhost network, however the build host needs to be
+	  configured to communicate with target host directly (e.g., having the
+	  keys in build host or configuring SSH Agent Forwarding, adding the
+	  target host to `authorized_keys`, etc). This was also the only mode
+	  available in legacy *nixos-rebuild*, so if you want to keep the same
+	  workflow this is the mode that should be used.
+
 *--use-substitutes*
 	When set, nixos-rebuild will add *--use-substitutes* to each invocation
 	of _nix-copy-closure_/_nix copy_. This will only affect the behavior of
