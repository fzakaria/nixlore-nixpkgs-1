From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pstoedit: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:32 +0000
Message-ID: <601308.patch.c102448808c3@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/c102448808c39b8cae1e58e722ee5d276f08f999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pstoedit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
index 19194bd7aec6..e0bce2f16403 100644
--- a/pkgs/by-name/ps/pstoedit/package.nix
+++ b/pkgs/by-name/ps/pstoedit/package.nix
@@ -34,10 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     autoreconfHook
+    imagemagick # Magick++-config, which configure calls by name
   ];
 
   env.LANG = "C";
@@ -47,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     touch doc/pstoedit.1 doc/pstoedit.pdf doc/pstoedit.htm
   '';
 
+  # Compiled-in name of the Ghostscript executable, which the wrapper puts on PATH
+  configureFlags = [ "GS=gs" ];
+
   # https://github.com/woglu/pstoedit/blob/v4.3/.github/workflows/c-cpp.yml#L21
   appendConfigureFlags = [
     "--disable-check_for_gs"
