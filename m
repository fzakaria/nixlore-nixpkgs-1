From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utf8cpp_4: init at 4.0.2
Date: Thu, 23 Nov 2023 05:25:32 +0000
Message-ID: <269374.patch.0fec8443d1ea@nixpkgs.nixlore.dev>
In-Reply-To: <269374@nixpkgs.nixlore.dev>
References: <269374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269374/commits/0fec8443d1ea331c36586816ce17530e6505b0fa
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/utf8cpp/4.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/utf8cpp/4.nix

diff --git a/pkgs/development/libraries/utf8cpp/4.nix b/pkgs/development/libraries/utf8cpp/4.nix
new file mode 100644
index 000000000000..b98c5ca929fc
--- /dev/null
+++ b/pkgs/development/libraries/utf8cpp/4.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "utf8cpp";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "nemtrif";
+    repo = "utfcpp";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-RzrQ62QEKgEL6rbvLd8nHQQPYb0pkQp/97Jt9CkqpLE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://github.com/nemtrif/utfcpp";
+    changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${version}";
+    description = "UTF-8 with C++ in a Portable Way";
+    license = licenses.boost;
+    maintainers = with maintainers; [ jobojeha ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1171a50e5c1a..9433e3305951 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41298,6 +41298,8 @@ with pkgs;
 
   utf8cpp = callPackage ../development/libraries/utf8cpp { };
 
+  utf8cpp_4 = callPackage ../development/libraries/utf8cpp/4.nix { };
+
   utf8proc = callPackage ../development/libraries/utf8proc { };
 
   unicode-paracode = callPackage ../tools/misc/unicode { };
