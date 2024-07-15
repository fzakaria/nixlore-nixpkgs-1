From: "mathis" <mathis.guilbaud@avisto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.giturlparse: init at 0.12.0
Date: Mon, 15 Jul 2024 12:38:12 +0000
Message-ID: <327352.patch.05ef34299c37@nixpkgs.nixlore.dev>
In-Reply-To: <327352@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352/commits/05ef34299c374085f17d97f773e0af744b0b2d80
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giturlparse/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/giturlparse/default.nix

diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
new file mode 100644
index 000000000000..37b26b14a5eb
--- /dev/null
+++ b/pkgs/development/python-modules/giturlparse/default.nix
@@ -0,0 +1,19 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "giturlparse";
+  version = "0.12.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "wP/3whrMQ1SRsXeVZuA4dXogXB/9y0fk+B6lKtjDhZo=";
+  };
+  meta = {
+    description = "Parse & rewrite git urls (supports GitHub, Bitbucket, Assembla ...)";
+    homepage = "https://github.com/nephila/giturlparse";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sailord vinetos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6b0da130ca3..b95c5af336a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4924,6 +4924,8 @@ self: super: with self; {
 
   gitpython = callPackage ../development/python-modules/gitpython { };
 
+  giturlparse = callPackage ../development/python-modules/giturlparse { };
+
   git-versioner = callPackage ../development/python-modules/git-versioner { };
 
   glad =  callPackage ../development/python-modules/glad { };
