From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Adjust deno to use the patch for reproducibility
Date: Wed, 10 Jul 2024 02:53:53 +0000
Message-ID: <326003.patch.524523997659@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/5245239976598a0d1c5a99cf5552e244c635f3c1
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 9d803160d575..f9be1e0a10b4 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -15,11 +15,12 @@ rustPlatform.buildRustPackage rec {
   pname = "deno";
   version = "1.44.4";
 
+  # That patch has already been accepted into deno and will be included in 1.45 🎉
   src = fetchFromGitHub {
-    owner = "denoland";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-DQrN5x+UiY6lLY1h96sTWBhD0jrvNyCdTwHsyFo95VE=";
+    owner = "zebreus";
+    repo = "deno";
+    rev = "f67761055b6e3e4346629d06a7ac6028f9d90410";
+    sha256 = "sha256-mlLq6gyoyz+6mnrF86YZ0iBLWXFZ19Qh84MveXG2rfs=";
   };
 
   cargoHash = "sha256-QGBFDFZpOqPj/U1PhMaTZ3mI+d2jG6vYAkW6aNG4wyQ=";
