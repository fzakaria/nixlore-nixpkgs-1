From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greed: init at 4.3
Date: Thu, 13 Feb 2025 11:16:07 +0000
Message-ID: <381720.patch.7dd3605083e8@nixpkgs.nixlore.dev>
In-Reply-To: <381720@nixpkgs.nixlore.dev>
References: <381720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381720/commits/7dd3605083e895fe47419400a6d97197697e88ee
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greed/package.nix | 55 +++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gr/greed/package.nix

diff --git a/pkgs/by-name/gr/greed/package.nix b/pkgs/by-name/gr/greed/package.nix
new file mode 100644
index 000000000000..1b55c221fabf
--- /dev/null
+++ b/pkgs/by-name/gr/greed/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  ncurses,
+  asciidoctor,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "greed";
+  version = "4.3";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "greed";
+    tag = finalAttrs.version;
+    hash = "sha256-NmX0hYHODe55N0edhdfdm0a/Yqm/UwkU/RREjYl3ePc=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-lcurses" "-lncurses" \
+      --replace-fail "BIN=/usr/games" "BIN=$out/bin" \
+      --replace-fail "/usr/share" "$out/share" \
+      --replace-fail "/usr/games/lib/greed.hs" "/var/lib/greed/greed.hs"
+  '';
+
+  buildInputs = [
+    ncurses
+  ];
+
+  nativeBuildInputs = [
+    asciidoctor
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man6
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    homepage = "http://www.catb.org/~esr/";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    description = "Game of Consumption";
+    changelog = "https://gitlab.com/esr/greed/-/blob/${finalAttrs.version}/NEWS.adoc?ref_type=tags";
+    mainProgram = "greed";
+  };
+})
