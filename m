From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vale-style-microsoft: init at 0.14.0
Date: Wed, 27 Mar 2024 12:42:23 +0000
Message-ID: <299481.patch.815b42de24ff@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/815b42de24ffaf0ae81d34ef33429239e1a9ef69
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../va/vale-style-microsoft/package.nix       | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-microsoft/package.nix

diff --git a/pkgs/by-name/va/vale-style-microsoft/package.nix b/pkgs/by-name/va/vale-style-microsoft/package.nix
new file mode 100644
index 000000000000..9c0b20975cc3
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-microsoft/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-microsoft";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "Microsoft";
+    rev = "v${version}";
+    hash = "sha256-22rGNLZOsWYQ+H3CcM2b1zOXV3kNPcgYqDpaCg1iv9o=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/Microsoft $out/share/vale/styles/Microsoft
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of the Microsoft Writing Style Guide";
+    homepage = "https://github.com/errata-ai/Microsoft";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
