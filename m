From: "Anuragh K P" <anuragh.kp@cubettech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add Sublist3r package
Date: Mon, 18 Nov 2024 17:48:33 +0000
Message-ID: <357035.patch.e61f8beff548@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/e61f8beff5482147ecbb799a4bad0463c03e19c7
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sublist3r/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/security/sublist3r/default.nix

diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
new file mode 100644
index 000000000000..2237440675aa
--- /dev/null
+++ b/pkgs/tools/security/sublist3r/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sublist3r";
+  version = "1.1"; # Version tag or commit hash of the repository
+
+  src = fetchFromGitHub {
+    owner = "aboul3la";
+    repo = "Sublist3r";
+    rev = "master"; # Or specify a commit hash for a specific version
+    sha256 = "nrnb3jAIHw6WXR7VLNmi1YdfMBzHEIiMlGSbrvEi6Uc=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    dnspython
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fast subdomains enumeration tool for penetration testers";
+    homepage = "https://github.com/aboul3la/Sublist3r";
+    license = licenses.gpl2Oss;
+    maintainers = [ maintainers.kpanuragh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6a847b642dd..67f67935e2c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19241,4 +19241,5 @@ with pkgs;
   tree-from-tags = callPackage ../by-name/tr/tree-from-tags/package.nix {
     ruby = ruby_3_1;
   };
+  sublist3r = callPackage ../tools/security/sublist3r { };
 }
