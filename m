From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eza: use finalAttrs pattern
Date: Wed, 02 Apr 2025 19:30:33 +0000
Message-ID: <395573.patch.4891878c1746@nixpkgs.nixlore.dev>
In-Reply-To: <395573@nixpkgs.nixlore.dev>
References: <395573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395573/commits/4891878c1746a4186f340f0e1193acbccf89a243
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eza/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index e94704b0e3ea..da3332090303 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -13,14 +13,14 @@
   exaAlias ? true,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eza";
   version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "eza-community";
     repo = "eza";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-edBFMqY+61kFumLTcVFgnmhE4d+bMVz+udR5h02kDk0=";
   };
 
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
   postInstall =
     ''
       for page in eza.1 eza_colors.5 eza_colors-explanation.5; do
-        sed "s/\$version/v${version}/g" "man/$page.md" |
+        sed "s/\$version/v${finalAttrs.version}/g" "man/$page.md" |
           pandoc --standalone -f markdown -t man >"man/$page"
       done
       installManPage man/eza.1 man/eza_colors.5 man/eza_colors-explanation.5
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
       written in Rust, so it’s small, fast, and portable.
     '';
     homepage = "https://github.com/eza-community/eza";
-    changelog = "https://github.com/eza-community/eza/releases/tag/v${version}";
+    changelog = "https://github.com/eza-community/eza/releases/tag/v${finalAttrs.version}";
     license = licenses.eupl12;
     mainProgram = "eza";
     maintainers = with maintainers; [
@@ -80,4 +80,4 @@ rustPlatform.buildRustPackage rec {
     ];
     platforms = platforms.unix ++ platforms.windows;
   };
-}
+})
