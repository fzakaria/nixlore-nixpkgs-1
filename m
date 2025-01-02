From: "Maxence Maireaux" <maxence@maireaux.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speakeasy-cli: init at v1.5.0
Date: Thu, 02 Jan 2025 16:17:57 +0000
Message-ID: <370293.patch.6aba218862a6@nixpkgs.nixlore.dev>
In-Reply-To: <370293@nixpkgs.nixlore.dev>
References: <370293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370293/commits/6aba218862a6c91271c6543b495f2f348a13eb59
X-GitHub-Login: flemzord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakeasy-cli/package.nix | 88 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/sp/speakeasy-cli/package.nix

diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
new file mode 100644
index 000000000000..a278f0f1ff4e
--- /dev/null
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -0,0 +1,88 @@
+{ lib, stdenv, fetchurl, unzip, nixosTests }:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "speakeasy-cli does not support system: ${system}";
+
+  pname = "speakeasy-cli";
+
+  x86_64-darwin-version = "1.129.1";
+  x86_64-darwin-sha256 = "sha256-b1D+Xzrjbp8e5PIc33h8+GLmOi9vlA8owP//Fp/6uXQ=";
+
+  x86_64-linux-version = "1.129.1";
+  x86_64-linux-sha256 = "sha256-Ez1m66IIDOPq+aAuJZGZFkXp+JhtfPe7o1LFiks9ccA=";
+
+  aarch64-darwin-version = "1.129.1";
+  aarch64-darwin-sha256 = "sha256-uLbjUxK2UsCp6Eedf/8b7QgRQJZps9llQBst8NPsFuE=";
+
+  aarch64-linux-version = "1.129.1";
+  aarch64-linux-sha256 = "sha256-INQ3Xc5bYDRX+C+mEPXhRX1DAV8/Ph7IqAzd9ApgGbY=";
+
+  version = {
+    x86_64-darwin = x86_64-darwin-version;
+    x86_64-linux = x86_64-linux-version;
+    aarch64-darwin = aarch64-darwin-version;
+    aarch64-linux = aarch64-linux-version;
+  }.${system} or throwSystem;
+
+  src =
+    let base = "https://github.com/speakeasy-api/speakeasy/releases/download";
+    in {
+      x86_64-darwin = fetchurl {
+        url = "${base}/v${version}/speakeasy_darwin_amd64.zip";
+        hash = x86_64-darwin-sha256;
+      };
+      x86_64-linux = fetchurl {
+        url = "${base}/v${version}/speakeasy_linux_amd64.zip";
+        hash = x86_64-linux-sha256;
+      };
+      aarch64-darwin = fetchurl {
+        url = "${base}/v${version}/speakeasy_darwin_arm64.zip";
+        hash = aarch64-darwin-sha256;
+      };
+      aarch64-linux = fetchurl {
+        url = "${base}/v${version}/speakeasy_linux_arm64.zip";
+        hash = aarch64-linux-sha256;
+      };
+    }.${system} or throwSystem;
+
+  meta = with lib; {
+    description = "CLI tool for Speakeasy";
+    mainProgram = "speakeasy";
+    changelog = "https://github.com/speakeasy-api/speakeasy/releases";
+    platforms =
+      [ "x86_64-darwin" "x86_64-linux" "aarch64-darwin" "aarch64-linux" ];
+    homepage = "https://www.speakeasyapi.dev/";
+    license = licenses.elastic20;
+    maintainers = with maintainers; [ flemzord ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+
+in stdenv.mkDerivation {
+  inherit pname version src meta;
+
+  nativeBuildInputs = [ unzip ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatch = true;
+  dontFixup = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir -p out
+    unzip "${src}" -d ./out
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall;
+    mkdir -p "$out/bin";
+    chmod a+x ./out/speakeasy;
+    cp -r ./out/* "$out";
+    mv "$out/speakeasy" "$out/bin/"
+    runHook postInstall
+  '';
+
+  passthru.tests = { inherit (nixosTests) speakeasy-cli; };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dd1d72fe069..ea6b69c6d516 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8236,6 +8236,8 @@ with pkgs;
 
   moon = callPackage ../development/tools/build-managers/moon/default.nix { };
 
+  speakeasy-cli = callPackage ../by-name/sp/speakeasy-cli { };
+
   mopsa = ocamlPackages.mopsa.bin;
 
   haskell-ci =
