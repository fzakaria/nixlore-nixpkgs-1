From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls-plus: init at 18.3.0
Date: Sun, 08 Dec 2024 23:58:35 +0000
Message-ID: <363410.patch.080c1694d292@nixpkgs.nixlore.dev>
In-Reply-To: <363410@nixpkgs.nixlore.dev>
References: <363410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363410/commits/080c1694d292688d61094014887bbed8419fbfd2
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltex-ls-plus/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltex-ls-plus/package.nix

diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
new file mode 100644
index 000000000000..cd7283b60565
--- /dev/null
+++ b/pkgs/by-name/lt/ltex-ls-plus/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenvNoCC, fetchurl, makeBinaryWrapper, jre_headless }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ltex-ls-plus";
+  version = "18.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/ltex-plus/ltex-ls-plus/releases/download/${version}/ltex-ls-plus-${version}.tar.gz";
+    sha256 = "sha256-TV8z8nYz2lFsL86yxpIWDh3hDEZn/7P0kax498oicls=";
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
+    for file in $out/bin/{ltex-ls-plus,ltex-cli-plus}; do
+      wrapProgram $file --set JAVA_HOME "${jre_headless}"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ltex-plus/ltex-ls-plus";
+    description = "LSP language server for LanguageTool";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ vinnymeller ];
+    platforms = jre_headless.meta.platforms;
+  };
+}
