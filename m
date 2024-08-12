From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] amf: init at 1.4.34-1787253
Date: Mon, 12 Aug 2024 21:34:38 +0000
Message-ID: <334241.patch.999df5035f41@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/999df5035f41ae462d488a8832feb2f89ce91938
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amf/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/am/amf/package.nix

diff --git a/pkgs/by-name/am/amf/package.nix b/pkgs/by-name/am/amf/package.nix
new file mode 100644
index 000000000000..13564a3e7a08
--- /dev/null
+++ b/pkgs/by-name/am/amf/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  libdrm,
+  amdenc,
+  autoPatchelfHook,
+}:
+
+let
+  amdgpuVersion = "6.1.3";
+  ubuntuVersion = "22.04";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amf";
+  version = "1.4.34-1787253";
+
+  src = fetchurl {
+    url = "https://repo.radeon.com/amdgpu/${amdgpuVersion}/ubuntu/pool/proprietary/a/amf-amdgpu-pro/amf-amdgpu-pro_${finalAttrs.version}.${ubuntuVersion}_amd64.deb";
+    hash = "sha256-5sMI0ktqQDTu5xOKP9T9vjaSIHQizF1wHhqJcVnY40c=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libdrm
+    amdenc
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 opt/amdgpu-pro/lib/x86_64-linux-gnu/* -t $out/lib
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    patchelf $out/lib/* --add-needed libamdenc64.so
+  '';
+
+  meta = {
+    description = "AMD's closed source Advanced Media Framework (AMF) driver";
+    homepage = "https://www.amd.com/en/support/download/drivers.html";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+})
