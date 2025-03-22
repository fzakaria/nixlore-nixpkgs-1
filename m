From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitile: init at 0.4.0
Date: Sat, 22 Mar 2025 00:01:07 +0000
Message-ID: <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
In-Reply-To: <391979@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979/commits/14f8dfc878338952175721d2f5b45831482b8f92
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitile/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitile/package.nix

diff --git a/pkgs/by-name/gi/gitile/package.nix b/pkgs/by-name/gi/gitile/package.nix
new file mode 100644
index 000000000000..f86d3b61800f
--- /dev/null
+++ b/pkgs/by-name/gi/gitile/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  makeWrapper,
+  guile,
+  guile-commonmark,
+  guile-fibers,
+  guile-gcrypt,
+  guile-git,
+  guile-gnutls,
+  guile-syntax-highlight,
+  pkg-config,
+}:
+stdenv.mkDerivation {
+  pname = "gitile";
+  version = "0.4.0";
+
+  src = fetchgit {
+    url = "https://git.lepiller.eu/git/gitile";
+    rev = "1feb300c0d3069b1180e62c5e989ac0ed353a248";
+    hash = "sha256-sJ8O2L8fYNQ/TXHsNcLQfZUwTte7ILYH0+eeDkmxGPo=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    guile
+    guile-commonmark
+    guile-fibers
+    guile-gcrypt
+    guile-git
+    guile-gnutls
+    guile-syntax-highlight
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  # disable the use of upstream hosted cat avatars generator for authors
+  postPatch = ''
+    substituteInPlace gitile/pages.scm \
+       --replace-fail "(p (img (@ (src ,(author-image (commit-author commit))))))" ""
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/gitile \
+         --prefix GUILE_LOAD_PATH : $out/${guile.siteDir}:$GUILE_LOAD_PATH \
+         --prefix GUILE_LOAD_COMPILED_PATH : $out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH
+  '';
+
+  meta = {
+    homepage = "https://git.lepiller.eu/gitile";
+    description = "Git forge written in Guile";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ abbe ];
+    platforms = guile.meta.platforms;
+  };
+}
