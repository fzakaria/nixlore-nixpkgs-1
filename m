From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ida-sdk_8: init at 8.4
Date: Mon, 11 Nov 2024 16:43:14 +0000
Message-ID: <355232.patch.9f43cc5b0788@nixpkgs.nixlore.dev>
In-Reply-To: <355232@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232/commits/9f43cc5b07886784989a1ba55a9a56929c38ca97
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-sdk_8/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/id/ida-sdk_8/package.nix

diff --git a/pkgs/by-name/id/ida-sdk_8/package.nix b/pkgs/by-name/id/ida-sdk_8/package.nix
new file mode 100644
index 000000000000..9743b3c2933c
--- /dev/null
+++ b/pkgs/by-name/id/ida-sdk_8/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  requireFile,
+  libarchive,
+}:
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    sdkName = "idasdk_pro${builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version}.zip";
+  in
+  {
+    pname = "ida-sdk_8";
+    version = "8.4";
+
+    src = requireFile {
+      name = sdkName;
+      hash = "sha256-NQqrsoFzxceAGYZ6xskJL9TueP1Jn/x54UqTnLnmHiE=";
+      message = ''
+        Unfortunately, you need to first obtain a copy of the IDA SDK v${finalAttrs.version} from Hex-Rays,
+        as we cannot download it for you automatically.
+
+        Please first head to <https://my.hex-rays.com> and log in with or register your IDA account.
+
+        If you do not yet have an IDA license, click on the "Shop" tab, press "+ Add item",
+        select "IDA Free Plan" under "Product offering", then fill in your billing information.
+
+        Once you have acquired your license or if you have a pre-existing license,
+        click on the "Download center" tab, select version "${finalAttrs.version}"
+        and download "SDK Pro" under the section "SDK and Utilities".
+
+        Once your SDK has been downloaded, you can add it to your Nix store by running either
+          nix-store --add-fixed sha256 ${sdkName}
+        or
+          nix-prefetch-url --type sha256 file:///path/to/${sdkName}
+      '';
+    };
+
+    nativeBuildInputs = [ libarchive ];
+
+    unpackCmd = "bsdtar -xf $curSrc";
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r . $out
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "SDK for the IDA decompiler and disassembler";
+      homepage = "https://hex-rays.com";
+      license = with lib.licenses; [ unfree ];
+      platforms = with lib.platforms; linux ++ darwin ++ windows;
+      maintainers = with lib.maintainers; [ pluiedev ];
+    };
+  }
+)
