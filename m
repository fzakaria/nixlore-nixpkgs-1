From: "Ariel" <miragearhitect@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naylib: init at 4.6.2
Date: Sun, 22 Oct 2023 11:56:23 +0000
Message-ID: <262728.patch.bece0dd63743@nixpkgs.nixlore.dev>
In-Reply-To: <262728@nixpkgs.nixlore.dev>
References: <262728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262728/commits/bece0dd63743250a65c427e3dd5b04dc36c2ac69
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/naylib/default.nix           | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/nim-packages/naylib/default.nix

diff --git a/pkgs/development/nim-packages/naylib/default.nix b/pkgs/development/nim-packages/naylib/default.nix
new file mode 100644
index 000000000000..ae5ca1ca9829
--- /dev/null
+++ b/pkgs/development/nim-packages/naylib/default.nix
@@ -0,0 +1,44 @@
+{ lib
+  , nimPackages
+  , fetchFromGitHub
+  , raylib
+  , libX11
+  , libXi
+  , libXxf86vm
+  , libxkbcommon
+  , libXcursor
+  , libXrandr 
+  , libXinerama 
+}:
+
+nimPackages.buildNimPackage rec {
+  pname = "naylib";
+  version = "4.6.2";
+
+  src = fetchFromGitHub {
+    owner = "planetis-m";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-18YiAzJ46dpD5JN+gH0MWKchZ5YLPBNcm9eVFnyy2Sw=";
+  };
+
+  propagatedBuildInputs = [ 
+    raylib 
+    libX11 
+    libXi 
+    libXxf86vm 
+    libxkbcommon 
+    libXcursor 
+    libXrandr 
+    libXinerama 
+  ];
+
+  doCheck = false; # no $DISPLAY available
+
+  meta = with lib; {
+    homepage = "https://github.com/planetis-m/naylib";
+    description = "Yet another raylib Nim wrapper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ miragearhitect ];
+  };
+}
