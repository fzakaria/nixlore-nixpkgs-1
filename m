From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] devenv: generate man pages and shell completions
Date: Mon, 23 Dec 2024 06:41:06 +0000
Message-ID: <367567.patch.5de4a42fd348@nixpkgs.nixlore.dev>
In-Reply-To: <367567@nixpkgs.nixlore.dev>
References: <367567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367567/commits/5de4a42fd348417f95d4cde501dd30ae8a58bdb6
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 3a707308a163..1afb85d7faf5 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
+  installShellFiles,
   rustPlatform,
   testers,
   cachix,
@@ -56,6 +57,7 @@ rustPlatform.buildRustPackage {
   '';
 
   nativeBuildInputs = [
+    installShellFiles
     makeBinaryWrapper
     pkg-config
     sqlx-cli
