From: "Jonathan Dickinson" <oss@jonathan.dickinson.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monaspace: init at v1.000
Date: Fri, 10 Nov 2023 00:00:30 +0000
Message-ID: <266552.patch.53512ccb2ea1@nixpkgs.nixlore.dev>
In-Reply-To: <266552@nixpkgs.nixlore.dev>
References: <266552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266552/commits/53512ccb2ea14564373b2c257781b5b9faba30ca
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/monaspace/default.nix | 35 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/data/fonts/monaspace/default.nix

diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
new file mode 100644
index 000000000000..3c9158f0ec71
--- /dev/null
+++ b/pkgs/data/fonts/monaspace/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "monaspace";
+  version = "1.000";
+
+  src = fetchzip {
+    url = "https://github.com/githubnext/monaspace/releases/download/v${version}/monaspace-v${version}.zip";
+    hash = "sha256-H8NOS+pVkrY9DofuJhPR2OlzkF4fMdmP2zfDBfrk83A=";
+    stripRoot = false;
+  };
+
+  outputs = [ "out" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/monaspace
+    mkdir -p $out/share/fonts/monaspace-variable
+
+    cp monaspace-v${version}/fonts/otf/*.otf $out/share/fonts/monaspace
+    cp monaspace-v${version}/fonts/variable/*.ttf $out/share/fonts/monaspace-variable
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Monaspace";
+    longDescription = "An innovative superfamily of fonts for code.";
+    homepage = "https://monaspace.githubnext.com/";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67b62f9e2e1f..901c1998c0cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6042,6 +6042,8 @@ with pkgs;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
+  monaspace = callPackage ../data/fonts/monaspace { };
+
   mons = callPackage ../tools/misc/mons { };
 
   monsoon = callPackage ../tools/security/monsoon { };
