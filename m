From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ltex-ls-plus: init at 17.0.1
Date: Wed, 18 Sep 2024 06:23:42 +0000
Message-ID: <342724.patch.69a3acc8ac69@nixpkgs.nixlore.dev>
In-Reply-To: <342724@nixpkgs.nixlore.dev>
References: <342724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342724/commits/69a3acc8ac69b10861e7c277bae038b110738adb
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltex-ls-plus/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltex-ls-plus/package.nix

diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
new file mode 100644
index 000000000000..33228df469a1
--- /dev/null
+++ b/pkgs/by-name/lt/ltex-ls-plus/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  jre_headless,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ltex-ls-plus";
+  version = "17.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/ltex-plus/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-S4d9yL4hgpdhqp6Vx87FUFqdUyj3k97QsJsGFyrDVDg=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -rfv bin/ lib/ $out
+    rm -fv $out/bin/.lsp-cli.json $out/bin/*.bat
+    wrapProgram $out/bin/ltex-ls-plus --set JAVA_HOME "${jre_headless}"
+    wrapProgram $out/bin/ltex-cli-plus --set JAVA_HOME "${jre_headless}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://ltex-plus.github.io/ltex-plus/";
+    description = "Grammar/Spell Checker Using LanguageTool with Support for LaTeX, Markdown, and Others";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ pwoelfel ];
+    platforms = jre_headless.meta.platforms;
+  };
+}
