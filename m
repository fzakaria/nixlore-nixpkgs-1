From: "Nathaniel Brough" <nathaniel.brough@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] promptfoo: Add promptfoo package
Date: Fri, 24 Nov 2023 22:43:23 +0000
Message-ID: <269731.patch.e41eb4356b5c@nixpkgs.nixlore.dev>
In-Reply-To: <269731@nixpkgs.nixlore.dev>
References: <269731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269731/commits/e41eb4356b5ce5efb50f389ba7b54f76d3a3d246
X-GitHub-Login: nathaniel-brough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promptfoo/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pr/promptfoo/package.nix

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
new file mode 100644
index 000000000000..f7b6aeb07a40
--- /dev/null
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -0,0 +1,28 @@
+{ buildNpmPackage
+, fetchFromGitHub
+, lib
+}:
+
+buildNpmPackage rec {
+  pname = "promptfoo";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    owner = "promptfoo";
+    repo = "promptfoo";
+    rev = "${version}";
+    hash = "sha256-fJZeao5/iTF1QTSdhUT4VurH0witOAVs0NT2sb2McYM=";
+  };
+
+  npmDepsHash = "sha256-IcMD8t+2Z2RwQ87j08zNQWlNhtRqDi2cD60ZPEAezww=";
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "Test your prompts, models, RAGs. Evaluate and compare LLM outputs, catch regressions, and improve prompt quality.";
+    homepage = "https://www.promptfoo.dev/";
+    changelog = "https://github.com/promptfoo/promptfoo/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = [ maintainers.nathanielbrough ];
+  };
+}
