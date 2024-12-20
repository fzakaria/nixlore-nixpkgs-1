From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] remove mainProgram attribute
Date: Fri, 20 Dec 2024 23:13:09 +0000
Message-ID: <366956.patch.f3ee5d2f4f57@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/f3ee5d2f4f574c3f41f2cc15ba492d69f0724602
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
index 568879d1416b..170c2b2d28bb 100644
--- a/pkgs/by-name/th/thorium/package.nix
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -33,14 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Chromium fork for Linux, Windows, MacOS, Android, and Raspberry Pi named after radioactive element No. 90.";
     homepage = "https://thorium.rocks/";
     license = lib.licenses.bsd3;
-    mainProgram = "thorium";
     maintainers = [ lib.maintainers.quinneden ];
     platforms = [ "aarch64-darwin" ]; # Upstream issue with building on x86_64-darwin, latest version only aarch64-darwin currently.
+
+    # undmg has a problem reading the dmg file during the unpack phase on systems other than aarch64-darwin.
+    # TODO: another way to unpack with this dependency?
     badPlatforms = [
       "aarch64-linux"
       "x86_64-linux"
     ];
-    # undmg has a problem reading the dmg file during the unpack phase on systems other than aarch64-darwin.
-    # TODO: another way to unpack with this dependency?
   };
 })
