From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lpairs2: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:42 +0000
Message-ID: <601254.patch.3ef86067af15@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/3ef86067af1524ae2199ea221dfddd6a937603f7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpairs2/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lp/lpairs2/package.nix b/pkgs/by-name/lp/lpairs2/package.nix
index d2dc5c3851bb..d34dd5b343a9 100644
--- a/pkgs/by-name/lp/lpairs2/package.nix
+++ b/pkgs/by-name/lp/lpairs2/package.nix
@@ -18,6 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-y4eRLWhfI4XMBtGCqdM/l69pftGGIbVjVEkz/v5ytZI=";
   };
 
+  postPatch = ''
+    # Host sdl2-config, which is not on PATH with strictDeps
+    substituteInPlace configure \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     SDL2_image
