From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] objectbox-c: init at 4.0.1
Date: Sun, 14 Jul 2024 03:26:17 +0000
Message-ID: <326998.patch.3da2c9ec756b@nixpkgs.nixlore.dev>
In-Reply-To: <326998@nixpkgs.nixlore.dev>
References: <326998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326998/commits/3da2c9ec756b8e740a4f194913e905fae1985374
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objectbox-c/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ob/objectbox-c/package.nix

diff --git a/pkgs/by-name/ob/objectbox-c/package.nix b/pkgs/by-name/ob/objectbox-c/package.nix
new file mode 100644
index 000000000000..65bd2d713d9b
--- /dev/null
+++ b/pkgs/by-name/ob/objectbox-c/package.nix
@@ -0,0 +1,60 @@
+{
+  autoPatchelfHook,
+  lib,
+  fetchzip,
+  stdenv,
+}:
+
+let
+  releases = {
+    x86_64-linux = {
+      suffix = "linux-x64.tar.gz";
+      hash = "sha256-ggsMj5Epx2i9yGCLm9dbdV7EC49Trd0dO11goE+vwqA=";
+    };
+    aarch64-linux = {
+      suffix = "linux-aarch64.tar.gz";
+      hash = "sha256-FqTcDzKs9SAn4rHq8YpjDLjvwlxcZzC6RYYoBQlkg+s=";
+    };
+  };
+  release =
+    releases.${stdenv.hostPlatform.system}
+      or (throw "objectbox-c is not supported for ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation rec {
+  pname = "objectbox-c";
+  version = "4.0.1";
+
+  src = fetchzip {
+    url = "https://github.com/objectbox/objectbox-c/releases/download/v${version}/objectbox-${release.suffix}";
+    inherit (release) hash;
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r * $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "C and C++ database for objects and structs";
+    homepage = "https://github.com/objectbox/objectbox-c";
+    changelog = "https://github.com/objectbox/objectbox-c/blob/${version}/CHANGELOG.md";
+    # lib is closed-source, and its usage is mediated by asl20
+    # https://github.com/objectbox/objectbox-c/issues/6
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames releases;
+  };
+}
