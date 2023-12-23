From: "Josh Spicer" <josh@joshspicer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add devcontainer CLI
Date: Sat, 23 Dec 2023 04:54:53 +0000
Message-ID: <276208.patch.d8e228ec7d2e@nixpkgs.nixlore.dev>
In-Reply-To: <276208@nixpkgs.nixlore.dev>
References: <276208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276208/commits/d8e228ec7d2e85a6560f52d5aa597d53e4160246
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/de/devcontainer/package.nix

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
new file mode 100644
index 000000000000..0268b892dac3
--- /dev/null
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -0,0 +1,28 @@
+{ lib
+  , stdenv
+}:
+
+stdenv.mkDerivation rec {
+    name = "devcontainer";
+    version = "0.55.0";
+
+    src = fetchTarball {
+        url = "https://registry.npmjs.org/@devcontainers/cli/-/cli-${version}.tgz";
+        sha256 = "sha256:07vh9b77mphxzv2ayd0kbmc0mngk7fpkka3ly05zcnzi9qqyvmgr";
+    };
+
+    installPhase = ''
+        mkdir -p $out/bin
+        mkdir -p $out/lib
+        cp -r $src/* $out/lib
+        chmod +x $out/lib/devcontainer.js
+        ln -s $out/lib/devcontainer.js $out/bin/devcontainer
+    '';
+
+    meta = with lib; {
+        description = "Development container reference implementation";
+        homepage = "https://containers.dev";
+        license = licenses.mit;
+        maintainers = with maintainers; [ joshspicer ];
+    };
+}
