From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vale-style-joblint: init at 0.4.1
Date: Wed, 27 Mar 2024 12:42:27 +0000
Message-ID: <299481.patch.933f649ea471@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/933f649ea4710596dc3df41e92dfa43789976e7a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../by-name/va/vale-style-joblint/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-joblint/package.nix

diff --git a/pkgs/by-name/va/vale-style-joblint/package.nix b/pkgs/by-name/va/vale-style-joblint/package.nix
new file mode 100644
index 000000000000..a6d9cef5fa08
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-joblint/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-joblint";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "Joblint";
+    rev = "v${version}";
+    hash = "sha256-zRz5ThOg5RLTZj3dYPe0PDvOF5DjO31lduSpi2Us87U=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/Joblint $out/share/vale/styles/Joblint
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of the Joblint linter";
+    homepage = "https://github.com/errata-ai/Joblint";
+    changelog = "https://github.com/errata-ai/Joblint/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
