From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] asak: install shell completions
Date: Sun, 22 Dec 2024 13:25:11 +0000
Message-ID: <367372.patch.3398adcd1616@nixpkgs.nixlore.dev>
In-Reply-To: <367372@nixpkgs.nixlore.dev>
References: <367372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367372/commits/3398adcd161628517ab43bfe668d8103ec8228f1
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asak/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asak/package.nix b/pkgs/by-name/as/asak/package.nix
index 1bcb077d90ca..5fe6039f39dd 100644
--- a/pkgs/by-name/as/asak/package.nix
+++ b/pkgs/by-name/as/asak/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  installShellFiles,
   alsa-lib,
   libjack2,
 }:
@@ -20,13 +21,23 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-SS4BDhORiTV/HZhL3F9zwF8oBu/VFVYhF5Jzp2j0QFI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   buildInputs = [
     alsa-lib
     libjack2
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd asak \
+      --bash target/completions/asak.bash \
+      --fish target/completions/asak.fish \
+      --zsh target/completions/_asak
+  '';
+
   meta = {
     description = "Cross-platform audio recording/playback CLI tool with TUI, written in Rust";
     homepage = "https://github.com/chaosprint/asak";
