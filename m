From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls-bin: init at 0.1.14
Date: Thu, 16 May 2024 04:45:47 +0000
Message-ID: <312120.patch.6eb8d0976c9e@nixpkgs.nixlore.dev>
In-Reply-To: <312120@nixpkgs.nixlore.dev>
References: <312120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312120/commits/6eb8d0976c9eb3880cac8b7163a407dcf1161ab1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starpls-bin/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/st/starpls-bin/package.nix

diff --git a/pkgs/by-name/st/starpls-bin/package.nix b/pkgs/by-name/st/starpls-bin/package.nix
new file mode 100644
index 000000000000..c6106ebd6126
--- /dev/null
+++ b/pkgs/by-name/st/starpls-bin/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "starpls-bin";
+  version = "0.1.14";
+
+  src = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/withered-magic/starpls/releases/download/v${finalAttrs.version}/starpls-linux-amd64";
+      hash = "sha256-PYU+Jv3uaJqJKw6zSNOPl+NlIQgfm38cOrRqTdNXY+8=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/withered-magic/starpls/releases/download/v${finalAttrs.version}/starpls-darwin-arm64";
+      hash = "sha256-9d1ybebguEUJu2PvMcToQEd8M4ajRrQUvBZqS6o0sbw=";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D $src $out/bin/starpls
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/withered-magic/starpls";
+    description = "A language server for Starlark";
+    license = licenses.asl20;
+    platforms = [ "aarch64-darwin" "x86_64-linux" ];
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "starpls";
+  };
+})
