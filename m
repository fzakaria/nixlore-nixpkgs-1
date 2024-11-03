From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sublist3r: init at 1.1.0
Date: Sun, 03 Nov 2024 13:42:24 +0000
Message-ID: <353380.patch.793fc219aa9e@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/793fc219aa9e6e6b628f146f69feff3ccc2bbc89
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sublist3r/default.nix | 23 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/sublist3r/default.nix

diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
new file mode 100644
index 000000000000..d11eb5553efb
--- /dev/null
+++ b/pkgs/tools/networking/sublist3r/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sublist3r";
+  version = "1.1.0";  # Replace with the latest version or tag if necessary
+
+  src = fetchFromGitHub {
+    owner = "aboul3la";
+    repo = "Sublist3r";
+    rev = "master";  # You can also use a specific commit or tag here
+    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";  # Updated with actual hash
+  };
+
+  propagatedBuildInputs = with python3Packages; [ requests dnspython ];
+
+  meta = with lib; {
+    description = "Fast subdomains enumeration tool for penetration testers";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.PNP-MA];  # Replace with your GitHub username
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 097233e66afa..b49491f9d58c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -248,6 +248,8 @@ with pkgs;
   aocd = with python3Packages; toPythonApplication aocd;
 
   aesfix = callPackage ../tools/security/aesfix { };
+ 
+ sublist3r = callPackage ../tools/networking/sublist3r { };
 
   aeskeyfind = callPackage ../tools/security/aeskeyfind { };
 
