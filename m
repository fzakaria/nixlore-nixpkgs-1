From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vale-style-proselint: init at 0.4.0
Date: Wed, 27 Mar 2024 12:42:26 +0000
Message-ID: <299481.patch.5a040ec3be50@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/5a040ec3be508d3734e29cdeac50b85c0843a7b3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../va/vale-style-proselint/package.nix       | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-proselint/package.nix

diff --git a/pkgs/by-name/va/vale-style-proselint/package.nix b/pkgs/by-name/va/vale-style-proselint/package.nix
new file mode 100644
index 000000000000..4e5603d18065
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-proselint/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-proselint";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "proselint";
+    rev = "v${version}";
+    hash = "sha256-faeWr1bRhnKsycJY89WqnRv8qIowUmz3EQvDyjtl63w=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/proselint $out/share/vale/styles/proselint
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of Python's proselint linter";
+    homepage = "https://github.com/errata-ai/proselint";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
