From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vale-style-readability: init at 0.1.1
Date: Wed, 27 Mar 2024 12:42:29 +0000
Message-ID: <299481.patch.0fc933bf8032@nixpkgs.nixlore.dev>
In-Reply-To: <299481@nixpkgs.nixlore.dev>
References: <299481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299481/commits/0fc933bf8032fb9629dce64eafbcad01890abd1f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../va/vale-style-readability/package.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/va/vale-style-readability/package.nix

diff --git a/pkgs/by-name/va/vale-style-readability/package.nix b/pkgs/by-name/va/vale-style-readability/package.nix
new file mode 100644
index 000000000000..ea264a52cc70
--- /dev/null
+++ b/pkgs/by-name/va/vale-style-readability/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vale-style-readability";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "readability";
+    rev = "v${version}";
+    hash = "sha256-5Y9v8QsZjC2w3/pGIcL5nBdhpogyJznO5IFa0s8VOOI=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/share/vale/styles
+    cp -R $src/Readability $out/share/vale/styles/Readability
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Vale-compatible implementations of many popular \"readability\" metrics";
+    homepage = "https://github.com/errata-ai/readability";
+    license = licenses.mit;
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.all;
+  };
+}
