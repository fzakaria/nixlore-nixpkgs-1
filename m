From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! bevy_cli: init at v0.1.0
Date: Sat, 08 Feb 2025 21:54:15 +0000
Message-ID: <380472.patch.a992e88d2880@nixpkgs.nixlore.dev>
In-Reply-To: <380472@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472/commits/a992e88d288081dad2bb564c234793f99b67bf10
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_cli/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
index fb7e0a338fa0..d5e7a1d8a6c1 100644
--- a/pkgs/by-name/be/bevy_cli/package.nix
+++ b/pkgs/by-name/be/bevy_cli/package.nix
@@ -8,12 +8,19 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "bevy_cli";
-  version = "v0.1.0";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "TheBevyFlock";
     repo = "bevy_cli";
-    rev = "lint-${version}";
+    # the rust workspace includes multiple crates, including
+    #
+    # - bevy_cli, which is the main CLI that hosts all subcommand
+    # - bevy_lint, which is just the linter part of the main CLI
+    #
+    # currently, only the linter has been released, but the main CLI also
+    # already exposes it and will be the goto-tool in the future
+    rev = "lint-v${version}";
     hash = "sha256-WjsShx7zvJENo4xRKnb0dwjfzzcvKyjQamH98owdo3A=";
   };
 
