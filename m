From: "Marco Burro" <marcoburro98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] trak: init at 0.0.4
Date: Wed, 17 Apr 2024 22:00:34 +0000
Message-ID: <304910.patch.319c87362fba@nixpkgs.nixlore.dev>
In-Reply-To: <304910@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910/commits/319c87362fba17225e677c277256b50a8062c63b
X-GitHub-Login: buurro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trak/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tr/trak/package.nix

diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
new file mode 100644
index 000000000000..df74077ec8da
--- /dev/null
+++ b/pkgs/by-name/tr/trak/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "trak";
+  version = "0.0.4";
+  pyproject = true;
+
+  src =
+    let
+      repo = fetchFromGitHub {
+        owner = "lcfd";
+        repo = "trak";
+        rev = "v${version}";
+        hash = "sha256-Lc5/i/OuAwHoPo8SeBZe+JSstZov8K/ku7EMyb2I9Ng=";
+      };
+    in
+    "${repo}/cli";
+
+  propagatedBuildInputs = with python3Packages; [
+    typer
+  ] ++ typer.optional-dependencies.all;
+
+  build-system = [ python3Packages.poetry-core ];
+
+  meta = with lib; {
+    description = "Keep a record of the time you dedicate to your projects.";
+    homepage = "https://github.com/lcfd/trak";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ buurro ];
+    mainProgram = "trak";
+  };
+}
