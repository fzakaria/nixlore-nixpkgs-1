From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onefetch: 2.21.0 -> 2.22.0
Date: Sun, 10 Nov 2024 20:50:34 +0000
Message-ID: <355063.patch.f4a848a25d59@nixpkgs.nixlore.dev>
In-Reply-To: <355063@nixpkgs.nixlore.dev>
References: <355063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355063/commits/f4a848a25d59208d2736754f06df2403dabaf48e
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onefetch/package.nix           | 6 +++---
 pkgs/by-name/on/onefetch/zstd-pkg-config.patch | 1 -
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index b874dacf0cba..72c2bdbc2eac 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -16,16 +16,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "onefetch";
-  version = "2.21.0";
+  version = "2.22.0";
 
   src = fetchFromGitHub {
     owner = "o2sh";
     repo = pname;
     rev = version;
-    hash = "sha256-KQs7b+skXQhHbfHIJkgowNY2FB6oS2V8TQFdkmElC/k=";
+    hash = "sha256-Gk1hoC6qsLYm7DbbaRSur6GdC9yXQe+mYLUJklXIwZ4=";
   };
 
-  cargoHash = "sha256-gKA1MMahoaDFia8LR33GG3jRttZzHwpUpFawlCQcy7g=";
+  cargoHash = "sha256-4YB10uj4ULhvhn+Yv0dRZO8fRxwm3lEAZ5v+MYHO7lI=";
 
   cargoPatches = [
     # enable pkg-config feature of zstd
diff --git a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
index 5e85a34d718b..51756917d6da 100644
--- a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
+++ b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
@@ -17,7 +17,6 @@ index a0a2777..ad146cb 100644
 @@ -65,6 +65,7 @@ time-humanize = { version = "0.1.3", features = ["time"] }
  tokei = "12.1.2"
  typetag = "0.2"
- parking_lot = "0.12"
 +zstd = { version = "*", features = ["pkg-config"] }
  
  [dev-dependencies]
