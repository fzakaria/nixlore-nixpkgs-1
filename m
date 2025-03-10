From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] changed: version = version -> inherit version; added: downloadPage & changelog in meta
Date: Mon, 10 Mar 2025 13:07:55 +0000
Message-ID: <388679.patch.d117a030ee47@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/d117a030ee47ddf2ac8a0a42e7ffe50a9a197304
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
index 8b0e38f8b6aa..f4c80924331c 100644
--- a/pkgs/by-name/wa/waterfox/package.nix
+++ b/pkgs/by-name/wa/waterfox/package.nix
@@ -78,7 +78,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waterfox";
-  version = version;
+  inherit version;
 
   src = fetchurl {
     url = "https://cdn1.waterfox.net/waterfox/releases/${finalAttrs.version}/Linux_x86_64/waterfox-${finalAttrs.version}.tar.bz2";
@@ -200,6 +200,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Privacy-focused, multi-platform web browser";
     homepage = "https://www.waterfox.net/";
+    downloadPage = "https://github.com/BrowserWorks/Waterfox";
+    changelog = "https://github.com/BrowserWorks/Waterfox/releases/tag/${version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
