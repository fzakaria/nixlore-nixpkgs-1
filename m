From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/42] serious-sam-classic: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:59 +0000
Message-ID: <579597.patch.9c3224307388@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/9c3224307388b7b574be4666a1af31b6a77def46
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/se/serious-sam-classic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/serious-sam-classic/package.nix b/pkgs/by-name/se/serious-sam-classic/package.nix
index e2bab1fa5ee1..6a36eb83b45d 100644
--- a/pkgs/by-name/se/serious-sam-classic/package.nix
+++ b/pkgs/by-name/se/serious-sam-classic/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/serioussam --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
     wrapProgram $out/bin/serioussamse --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
+    install -Dm644 ../appimage/serioussam{,se}/*.appdata.xml -t $out/share/metainfo
   '';
 
   meta = {
