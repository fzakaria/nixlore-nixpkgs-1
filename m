From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vale-style-alex: init at 0.2.1
Date: Wed, 27 Mar 2024 12:42:28 +0000
Message-ID: <299481.patch.dcc061aa8564@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/dcc061aa856490c53e94106094173ae1fb3ea316
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/va/vale-style-alex/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-alex/package.nix

diff --git a/pkgs/by-name/va/vale-style-alex/package.nix b/pkgs/by-name/va/vale-style-alex/package.nix
new file mode 100644
index 000000000000..704595facfe9
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-alex/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-alex";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "alex";
+    rev = "v${version}";
+    hash = "sha256-xNF7se2FwKgNe5KYx/zvGWpIwBsBADYGH4JV1lUww+Q=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/alex $out/share/vale/styles/alex
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of the guidelines enforced by the alex linter: catch insensitive, inconsiderate writing";
+    homepage = "https://github.com/errata-ai/alex";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
