From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fumosay: init at 1.2.2
Date: Fri, 07 Mar 2025 21:02:45 +0000
Message-ID: <388027.patch.c927a5be2b17@nixpkgs.nixlore.dev>
In-Reply-To: <388027@nixpkgs.nixlore.dev>
References: <388027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388027/commits/c927a5be2b178e2bd584d55784fab05358e90c40
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fumosay/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/fu/fumosay/package.nix

diff --git a/pkgs/by-name/fu/fumosay/package.nix b/pkgs/by-name/fu/fumosay/package.nix
new file mode 100644
index 000000000000..be089005f021
--- /dev/null
+++ b/pkgs/by-name/fu/fumosay/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  libunistring,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fumosay";
+  version = "1.2.2";
+
+  buildInputs = [
+    libunistring
+  ];
+
+  src = fetchFromGitHub {
+    owner = "randomtwdude";
+    repo = "fumosay";
+    rev = "baa28c814f45b6b36f7896729e4388ac56fb1136";
+    sha256 = "sha256-W6cOjYSw7EL5FCfsbmVBMPLGoXXx+7MoWJQEjtmvy/A=";
+  };
+
+  buildPhase = "$CC -o fumosay fumosay.c fumoutil.c fumolang.c -lm -lunistring";
+  installPhase = ''
+    mkdir -p $out/bin
+    mv ./fumosay $out/bin
+  '';
+}
