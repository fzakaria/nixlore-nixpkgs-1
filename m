From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: add --build-graph to man page
Date: Wed, 18 Dec 2024 23:23:54 +0000
Message-ID: <366364.patch.d2ab4fbd1ada@nixpkgs.nixlore.dev>
In-Reply-To: <366364@nixpkgs.nixlore.dev>
References: <366364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366364/commits/d2ab4fbd1ada4eed4f8c0c27892a6ce70ae2904b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
index 25581f91c0f3..56777d567b58 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
@@ -23,6 +23,7 @@ _nixos-rebuild_ \[--verbose] [--max-jobs MAX_JOBS] [--cores CORES] [--log-format
 	\[--no-build-output] [--use-substitutes] [--help] [--file FILE] [--attr ATTR] [--flake [FLAKE]] [--no-flake] [--install-bootloader] [--profile-name PROFILE_NAME]++
 	\[--specialisation SPECIALISATION] [--rollback] [--upgrade] [--upgrade-all] [--json] [--ask-sudo-password] [--sudo] [--fast]++
 	\[--build-host BUILD_HOST] [--target-host TARGET_HOST]++
+	\[--build-graph {nix,nom}]
 	\[{switch,boot,test,build,edit,repl,dry-build,dry-run,dry-activate,build-vm,build-vm-with-bootloader,list-generations}]
 
 # DESCRIPTION
@@ -278,6 +279,10 @@ It must be one of the following:
 	option, it is possible to build non-flake NixOS configurations even if
 	the current NixOS systems uses flakes.
 
+*--build-graph* _{nix,nom}_
+	When set to _nom_, it will use _nix-output-monitor_ instead of _nix_
+	to show the progress of the build process.
+
 In addition, *nixos-rebuild* accepts following options from nix commands that
 the tool calls:
 
