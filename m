From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iptraf-ng: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:07:33 +0000
Message-ID: <601251.patch.9fae75c7d5c7@nixpkgs.nixlore.dev>
In-Reply-To: <601251@nixpkgs.nixlore.dev>
References: <601251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601251/commits/9fae75c7d5c7de5294ae5ce73cf8a9f7bf3f86dc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptraf-ng/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ip/iptraf-ng/package.nix b/pkgs/by-name/ip/iptraf-ng/package.nix
index 29baaf2cc269..abda6484d0d6 100644
--- a/pkgs/by-name/ip/iptraf-ng/package.nix
+++ b/pkgs/by-name/ip/iptraf-ng/package.nix
@@ -16,6 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-SM1cJYNnZlGl3eWaYd8DlPrV4AL9nck1tjdOn0CHVUw=";
   };
 
+  postPatch = ''
+    # Host ncursesw6-config, which is not on PATH with strictDeps
+    substituteInPlace Makefile \
+      --replace-fail "ncursesw6-config" "${lib.getExe' (lib.getDev ncurses) "ncursesw6-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ ncurses ];
 
   makeFlags = [
