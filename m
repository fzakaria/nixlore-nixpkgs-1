From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] comical: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:48 +0000
Message-ID: <601005.patch.59af71922e83@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/59af71922e832048fc97f4bcf6ee558360ec03e6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comical/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/comical/package.nix b/pkgs/by-name/co/comical/package.nix
index 789288f68988..1cffd391c249 100644
--- a/pkgs/by-name/co/comical/package.nix
+++ b/pkgs/by-name/co/comical/package.nix
@@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./wxgtk-3.2.patch
   ];
 
+  postPatch = ''
+    substituteInPlace Makefile src/Makefile \
+      --replace-fail '`wx-config' '`${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     hexdump
   ];
