From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-rebuild-ng: document build-image in manpage
Date: Sun, 05 Jan 2025 14:17:14 +0000
Message-ID: <371142.patch.fbb00d3034c1@nixpkgs.nixlore.dev>
In-Reply-To: <371142@nixpkgs.nixlore.dev>
References: <371142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371142/commits/fbb00d3034c1bb3bd96ba050baeadc159280c6e1
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/nixos-rebuild.8.scd       | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
index 25581f91c0f3..cc4fc3a19ca8 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
@@ -22,8 +22,9 @@ _nixos-rebuild_ \[--verbose] [--max-jobs MAX_JOBS] [--cores CORES] [--log-format
 	\[--no-update-lock-file] [--no-write-lock-file] [--no-registries] [--commit-lock-file] [--update-input UPDATE_INPUT] [--override-input OVERRIDE_INPUT OVERRIDE_INPUT]++
 	\[--no-build-output] [--use-substitutes] [--help] [--file FILE] [--attr ATTR] [--flake [FLAKE]] [--no-flake] [--install-bootloader] [--profile-name PROFILE_NAME]++
 	\[--specialisation SPECIALISATION] [--rollback] [--upgrade] [--upgrade-all] [--json] [--ask-sudo-password] [--sudo] [--fast]++
+	\[--image-variant VARIANT]++
 	\[--build-host BUILD_HOST] [--target-host TARGET_HOST]++
-	\[{switch,boot,test,build,edit,repl,dry-build,dry-run,dry-activate,build-vm,build-vm-with-bootloader,list-generations}]
+	\[{switch,boot,test,build,edit,repl,dry-build,dry-run,dry-activate,build-image,build-vm,build-vm-with-bootloader,list-generations}]
 
 # DESCRIPTION
 
@@ -106,6 +107,13 @@ It must be one of the following:
 *repl*
 	Opens the configuration in *nix repl*.
 
+*build-image*
+	Build a disk-image variant, pre-configured for the given
+	platform/provider. Select a variant with the *--image-variant* option
+	or run without any options to get a list of available variants.
+
+		$ nixos-rebuild build-image --image-variant proxmox
+
 *build-vm*
 	Build a script that starts a NixOS virtual machine with the desired
 	configuration. It leaves a symlink _result_ in the current directory that
@@ -206,6 +214,11 @@ It must be one of the following:
 	Activates given specialisation; when not specified, switching and testing
 	will activate the base, unspecialised system.
 
+*--image-variant* _variant_
+	Selects an image variant to build from the _config.system.build.images_
+	attribute of the given configuration. A list of variants is printed if
+	this option remains unset.
+
 *--build-host* _host_
 	Instead of building the new configuration locally, use the specified host
 	to perform the build. The host needs to be accessible with ssh, and must
