From: "Lutz Berger" <lutz.berger@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] umdoc: init at 0.3.0
Date: Mon, 14 Oct 2024 05:39:00 +0000
Message-ID: <348445.patch.c5dafc98d471@nixpkgs.nixlore.dev>
In-Reply-To: <348445@nixpkgs.nixlore.dev>
References: <348445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348445/commits/c5dafc98d471bf15d363d9bd86ac52a00e20c9a1
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/umdoc/default.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/tools/typesetting/umdoc/default.nix

diff --git a/pkgs/tools/typesetting/umdoc/default.nix b/pkgs/tools/typesetting/umdoc/default.nix
new file mode 100644
index 000000000000..404161dfeaa4
--- /dev/null
+++ b/pkgs/tools/typesetting/umdoc/default.nix
@@ -0,0 +1,26 @@
+{ 
+  stdenv,
+  cmake,
+  texliveFull
+  }:
+
+stdenv.mkDerivation {
+  name = "umdoc";
+  version = "0.3.0";
+  src = fetchGit {
+	url = "https://github.com/craflin/umdoc.git";
+   	ref = "master";
+        submodules = true;
+  };
+
+  postPatch = ''
+     sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
+     head -n 42 CMakeLists.txt > tmp.txt
+     mv tmp.txt CMakeLists.txt
+  '';
+  buildPhase =''
+  '';
+
+  buildInputs = [ cmake texliveFull ];
+
+}
