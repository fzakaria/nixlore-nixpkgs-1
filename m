From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bws: install completions
Date: Sat, 06 Apr 2024 18:01:10 +0000
Message-ID: <302153.patch.6ecf48c9367a@nixpkgs.nixlore.dev>
In-Reply-To: <302153@nixpkgs.nixlore.dev>
References: <302153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302153/commits/6ecf48c9367a28839f2d9c8d58b742472a35533b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bws/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/bws/default.nix b/pkgs/tools/security/bws/default.nix
index 34ab7284e3b5..86ee953c0bdc 100644
--- a/pkgs/tools/security/bws/default.nix
+++ b/pkgs/tools/security/bws/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, installShellFiles
 , pkg-config
 , oniguruma
 , openssl
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
+    installShellFiles
     pkg-config
   ] ++ lib.optionals stdenv.isLinux [
     perl
@@ -51,6 +53,13 @@ rustPlatform.buildRustPackage rec {
 
   buildAndTestSubdir = "crates/bws";
 
+  postInstall = ''
+    installShellCompletion --cmd bws \
+      --bash <($out/bin/bws completions bash) \
+      --fish <($out/bin/bws completions fish) \
+      --zsh <($out/bin/bws completions zsh)
+  '';
+
   meta = {
     changelog = "https://github.com/bitwarden/sdk/blob/${src.rev}/CHANGELOG.md";
     description = "Bitwarden Secrets Manager CLI";
