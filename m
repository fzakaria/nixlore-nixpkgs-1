From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitu: 0.17.1 -> 0.19.1
Date: Mon, 22 Apr 2024 17:14:28 +0000
Message-ID: <306059.patch.e63af417e813@nixpkgs.nixlore.dev>
In-Reply-To: <306059@nixpkgs.nixlore.dev>
References: <306059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306059/commits/e63af417e813f5aab106082cd1c5cf30d907012a
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitu/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitu/package.nix b/pkgs/by-name/gi/gitu/package.nix
index 8754c3bb7ed7..247a825ccc55 100644
--- a/pkgs/by-name/gi/gitu/package.nix
+++ b/pkgs/by-name/gi/gitu/package.nix
@@ -12,21 +12,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitu";
-  version = "0.17.1";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "altsem";
     repo = "gitu";
     rev = "v${version}";
-    hash = "sha256-9OY6zBW7UA4lTH+NI61xuil5p2ChQESXrG2zTxdJblE=";
+    hash = "sha256-SQubZazI6ZOQFTAdsfHd/GbdXcCOEX7gvipKduQ5Nr0=";
   };
 
-  cargoHash = "sha256-gVmoKneAtC5dJh5Z+3aXwxCixrPZTRcxQRpoSh4S1e4=";
+  cargoHash = "sha256-RunJw5UIVq/L3cCZIJqe3B4TEhMk3xYkUgvuqyMeJ1g=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
+  # TODO:
+  #   - unvendor tree-sitter (added in 0.18.0)
   buildInputs = [
     libgit2
     openssl
