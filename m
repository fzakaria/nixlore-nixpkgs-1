From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mediawiki-dump-generator: init at unstable-2023-12-18
Date: Fri, 05 Jan 2024 10:17:46 +0000
Message-ID: <278911.patch.af13a64eefed@nixpkgs.nixlore.dev>
In-Reply-To: <278911@nixpkgs.nixlore.dev>
References: <278911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278911/commits/af13a64eefed1c88cfc924eb41e541c640bb3d40
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/mediawiki-dump-generator/package.nix   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/me/mediawiki-dump-generator/package.nix

diff --git a/pkgs/by-name/me/mediawiki-dump-generator/package.nix b/pkgs/by-name/me/mediawiki-dump-generator/package.nix
new file mode 100644
index 000000000000..57b6aa34e307
--- /dev/null
+++ b/pkgs/by-name/me/mediawiki-dump-generator/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "mediawiki-dump-generator";
+  version = "unstable-2023-12-18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mediawiki-client-tools";
+    repo = "mediawiki-dump-generator";
+    rev = "e19ffbc13278c09400600dfc4a2c006ad74fa663";
+    hash = "sha256-fxpywv1W3XFnCIwOw9JByFahJWeWIOjMK79X5a3SjBo=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    file-read-backwards
+    internetarchive
+    lxml
+    mwclient
+    pre-commit-poetry-export
+    pymysql
+    pywikibot
+    requests
+    urllib3
+    wikitools3
+  ];
+
+  pythonImportsCheck = [ "wikiteam3" ];
+
+  meta = with lib; {
+    description = "Python 3 tools for downloading and preserving wikis";
+    homepage = "https://github.com/mediawiki-client-tools/mediawiki-dump-generator";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    mainProgram = "dumpgenerator";
+  };
+}
