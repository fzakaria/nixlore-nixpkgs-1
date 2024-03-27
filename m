From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vale-style-write-good: init at 0.4.0
Date: Wed, 27 Mar 2024 12:42:25 +0000
Message-ID: <299481.patch.b2792c5002d4@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/b2792c5002d4b5d83f829bca7184ef071635b276
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../va/vale-style-write-good/package.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-write-good/package.nix

diff --git a/pkgs/by-name/va/vale-style-write-good/package.nix b/pkgs/by-name/va/vale-style-write-good/package.nix
new file mode 100644
index 000000000000..664cb867bf88
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-write-good/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-write-good";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "write-good";
+    rev = "v${version}";
+    hash = "sha256-KQzY6MeHV/owPVmUAfzGUO0HmFPkD7wdQqOvBkipwP8=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/write-good $out/share/vale/styles/write-good
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of the write-good linter";
+    homepage = "https://github.com/errata-ai/write-good";
+    changelog = "https://github.com/errata-ai/write-good/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
