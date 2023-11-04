From: "Snowflake" <snowflake@pissmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neoss: init at 1.1.8
Date: Sat, 04 Nov 2023 02:45:21 +0000
Message-ID: <265373.patch.e98a760da585@nixpkgs.nixlore.dev>
In-Reply-To: <265373@nixpkgs.nixlore.dev>
References: <265373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265373/commits/e98a760da5853e55c51e4c031ec854781056fff5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neoss/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ne/neoss/package.nix

diff --git a/pkgs/by-name/ne/neoss/package.nix b/pkgs/by-name/ne/neoss/package.nix
new file mode 100644
index 000000000000..bfe3f4e193c5
--- /dev/null
+++ b/pkgs/by-name/ne/neoss/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "neoss";
+  version = "1.1.8";
+
+  src = fetchFromGitHub {
+    owner = "PabloLec";
+    repo = "neoss";
+    rev = version;
+    hash = "sha256-1palorAZ58eHWAyQwfrz1RJGm8kwmR3UwvfI4bqstN0=";
+  };
+
+  npmDepsHash = "sha256-jmFhkV80D8SQcC3pRWg2FfQ0v3ur/gChAELpa66KpL8=";
+
+  meta = with lib; {
+    description = "User-friendly and detailed socket statistics with a Terminal UI";
+    homepage = "https://github.com/PabloLec/neoss";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ snowflake ];
+    mainProgram = "neoss";
+  };
+}
