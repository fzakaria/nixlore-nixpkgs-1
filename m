From: "Sarah Dellysse" <me@sqlazer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filebrowser: init at 2.23.0
Date: Wed, 24 Apr 2024 14:34:56 +0000
Message-ID: <306554.patch.1d756b983c66@nixpkgs.nixlore.dev>
In-Reply-To: <306554@nixpkgs.nixlore.dev>
References: <306554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306554/commits/1d756b983c66c1ceae5dce4175f54c60fa93140b
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/filebrowser.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fi/filebrowser/filebrowser.nix

diff --git a/pkgs/by-name/fi/filebrowser/filebrowser.nix b/pkgs/by-name/fi/filebrowser/filebrowser.nix
new file mode 100644
index 000000000000..ffdc99b908c9
--- /dev/null
+++ b/pkgs/by-name/fi/filebrowser/filebrowser.nix
@@ -0,0 +1,45 @@
+{ stdenv, lib, fetchurl }:
+let
+  pname = "filebrowser";
+  version = "2.28.0";
+  sources = {
+    x86_64-linux = {
+      url =
+        "https://github.com/filebrowser/filebrowser/releases/download/v${version}/linux-amd64-filebrowser.tar.gz";
+      hash = "sha256-GNRSiEmOfUo+I+MvEFy+Zcrcktbk3DNGR9/ElrLU3fw=";
+    };
+  };
+in stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = let
+    platform = stdenv.hostPlatform.system;
+    platforms = builtins.attrNames sources;
+  in if (builtins.elem platform platforms) then
+    fetchurl sources."${platform}"
+  else
+    throw
+    "Source for ${pname} unavailable for system '${platform}'";
+
+  nativeBuildInputs = [ ];
+
+  buildInputs = [ ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D filebrowser $out/bin/filebrowser
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://filebrowser.org";
+    description = "Web File Browser";
+    license = lib.licenses.asl20;
+    mainProgram = "filebrowser";
+    maintainers = [ lib.maintainers.sqlazer ];
+    platforms = builtins.attrNames sources;
+  };
+}
+
