From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vale-style-google: init at 0.6.0
Date: Wed, 27 Mar 2024 12:42:24 +0000
Message-ID: <299481.patch.d5a00f6bdee4@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/d5a00f6bdee425f8f0fff7a124ec15d70c127835
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/va/vale-style-google/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-google/package.nix

diff --git a/pkgs/by-name/va/vale-style-google/package.nix b/pkgs/by-name/va/vale-style-google/package.nix
new file mode 100644
index 000000000000..64fe6a8be984
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-google/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-google";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "Google";
+    rev = "v${version}";
+    hash = "sha256-TQS/hgS6tEWPSuZpEbX65MdYSE/+HJVcnzIuQbhIG2M=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/Google $out/share/vale/styles/Google
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Vale-compatible implementation of the Google Developer Documentation Style Guide";
+    homepage = "https://github.com/errata-ai/Google";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
