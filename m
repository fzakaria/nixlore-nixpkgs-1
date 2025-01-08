From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] courier-unicode: init at 2.3.1
Date: Wed, 08 Jan 2025 14:17:15 +0000
Message-ID: <372150.patch.095321be4b2f@nixpkgs.nixlore.dev>
In-Reply-To: <372150@nixpkgs.nixlore.dev>
References: <372150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372150/commits/095321be4b2f296e70af5af06a886e1d8c34d9a3
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/courier-unicode/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/co/courier-unicode/package.nix

diff --git a/pkgs/by-name/co/courier-unicode/package.nix b/pkgs/by-name/co/courier-unicode/package.nix
new file mode 100644
index 000000000000..c9a8354d70c5
--- /dev/null
+++ b/pkgs/by-name/co/courier-unicode/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  perl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "courier-unicode";
+  version = "2.3.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/courier/courier-unicode/${version}/courier-unicode-${version}.tar.bz2";
+    sha256 = "sha256-uD7mRqR8Kp1pL7bvuThWRmjDLsF51PrAwH6s6KG4/JE=";
+  };
+
+  nativeBuildInputs = [
+    perl
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    homepage = "http://www.courier-mta.org/unicode/";
+    description = "The Courier Unicode Library is used by most other Courier packages";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+}
