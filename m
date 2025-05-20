From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusion-pixel-font: init at 2025.03.14
Date: Tue, 20 May 2025 10:55:23 +0000
Message-ID: <409029.patch.a81926e4c0d1@nixpkgs.nixlore.dev>
In-Reply-To: <409029@nixpkgs.nixlore.dev>
References: <409029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409029/commits/a81926e4c0d11cf75f766c033e48bca4c009e73f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fusion-pixel-font/default.nix | 88 +++++++++++++++++++
 pkgs/data/fonts/fusion-pixel-font/hashes.json | 44 ++++++++++
 pkgs/data/fonts/fusion-pixel-font/update.py   | 53 +++++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 pkgs/data/fonts/fusion-pixel-font/default.nix
 create mode 100644 pkgs/data/fonts/fusion-pixel-font/hashes.json
 create mode 100644 pkgs/data/fonts/fusion-pixel-font/update.py

diff --git a/pkgs/data/fonts/fusion-pixel-font/default.nix b/pkgs/data/fonts/fusion-pixel-font/default.nix
new file mode 100644
index 000000000000..6f4351f60065
--- /dev/null
+++ b/pkgs/data/fonts/fusion-pixel-font/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+let
+  buildHashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+
+  fusion-pixel-font =
+    {
+      fontSize,
+      fontStyle,
+      fontFormat,
+    }:
+
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      pname = "fusion-pixel-font-${fontSize}-${fontStyle}-${fontFormat}";
+      version = "2025.03.14";
+
+      src = fetchurl {
+        url = "https://github.com/TakWolf/fusion-pixel-font/releases/download/${finalAttrs.version}/${finalAttrs.pname}-v${finalAttrs.version}.zip";
+        hash = buildHashes."${finalAttrs.pname}";
+      };
+
+      sourceRoot = ".";
+      nativeBuildInputs = [ unzip ];
+
+      installPhase = ''
+        find . -name '*.ttf'   -exec install -Dt $out/share/fonts/truetype {} \;
+        find . -name '*.ttc'   -exec install -Dt $out/share/fonts/truetype {} \;
+        find . -name '*.otf'   -exec install -Dt $out/share/fonts/opentype {} \;
+        find . -name '*.otc'   -exec install -Dt $out/share/fonts/opentype {} \;
+        find . -name '*.woff2' -exec install -Dt $out/share/fonts/woff2 {} \;
+        find . -name '*.bdf'   -exec install -Dt $out/share/fonts/misc {} \;
+        find . -name '*.pcf'   -exec install -Dt $out/share/fonts/misc {} \;
+      '';
+
+      meta = {
+        homepage = "https://github.com/TakWolf/fusion-pixel-font";
+        description = ''
+          fusion pixel font ${fontSize} ${fontStyle} ${fontFormat}, Open Source CJK Pixel Font
+        '';
+        license = lib.licenses.ofl;
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ chillcicada ];
+      };
+    });
+in
+
+lib.listToAttrs (
+  map
+    (
+      variant:
+      let
+        fontSize = variant.fontSize;
+        fontStyle = variant.fontStyle;
+        fontFormat = variant.fontFormat;
+      in
+      {
+        name = "${fontSize}-${fontStyle}-${fontFormat}";
+        value = fusion-pixel-font { inherit fontSize fontStyle fontFormat; };
+      }
+    )
+    (
+      lib.cartesianProduct {
+        fontSize = [
+          "12px"
+          "10px"
+          "8px"
+        ];
+        fontStyle = [
+          "proportional"
+          "monospaced"
+        ];
+        fontFormat = [
+          "ttf"
+          "ttc"
+          "otc"
+          "otf"
+          "woff2"
+          "bdf"
+          "pcf"
+        ];
+      }
+    )
+)
diff --git a/pkgs/data/fonts/fusion-pixel-font/hashes.json b/pkgs/data/fonts/fusion-pixel-font/hashes.json
new file mode 100644
index 000000000000..740c59eabb96
--- /dev/null
+++ b/pkgs/data/fonts/fusion-pixel-font/hashes.json
@@ -0,0 +1,44 @@
+{
+  "fusion-pixel-font-12px-proportional-ttf": "sha256-iX0ZvFod7mmflukkSJ/ZimxzHUC5v/PhpDHkQTG+7vo=",
+  "fusion-pixel-font-12px-proportional-ttc": "sha256-u/yXjyzTX0rb4soJmWjx07Gd4G1NYlJJuz5IQ445+sI=",
+  "fusion-pixel-font-12px-proportional-otc": "sha256-JchiwI+uXfdeN6+8RUnlGrUpeO90NTTICFowBE+hm/4=",
+  "fusion-pixel-font-12px-proportional-otf": "sha256-qKxeLOVA+g/cKZtdI4UqMEBP2bIKmUhEDVMiNm5uE5A=",
+  "fusion-pixel-font-12px-proportional-woff2": "sha256-BNT035CbmImeTnrITE2Kn4w9p4AAZjmZzTK2Ta0wjog=",
+  "fusion-pixel-font-12px-proportional-bdf": "sha256-cocMwWoiUj7tULraiXqbFIFJQraVUEsfXqQPiusv1HE=",
+  "fusion-pixel-font-12px-proportional-pcf": "sha256-UdXUUyHWS24S22mAmO731SIm7VaAZ5vZB4/K8/LT2Aw=",
+  "fusion-pixel-font-12px-monospaced-ttf": "sha256-G7XuOqjKIeRcMxYVP8T69up1RbYHdTDBmsMHU3IurvM=",
+  "fusion-pixel-font-12px-monospaced-ttc": "sha256-UuPKj5fBHVY1r7JlKmD0hTULNp9wTJ4fQMeCnNPo4yY=",
+  "fusion-pixel-font-12px-monospaced-otc": "sha256-nIU3TY74bnb0KOkMXFxbHLIsO0ayaooucVH0TK57k5A=",
+  "fusion-pixel-font-12px-monospaced-otf": "sha256-gwjsODtIzQgM4Ns7BiHk8JZjwtFrps8b68kQNkXBj/0=",
+  "fusion-pixel-font-12px-monospaced-woff2": "sha256-JN/BLL6BhmYdg5gdOHDPCnMhVIwINflD3esz7uafRt8=",
+  "fusion-pixel-font-12px-monospaced-bdf": "sha256-59qWT9/s4s2Wjo/rH1zlpCtst3o142rODNHCEAyt3xw=",
+  "fusion-pixel-font-12px-monospaced-pcf": "sha256-QsbsqOlt4wgh5+Ze52lonrcASV90yAo8lFomnbJ013I=",
+  "fusion-pixel-font-10px-proportional-ttf": "sha256-oJHNriFxvJAEkMELmFE3USOB8EE3kX70BVNjwH8WV4g=",
+  "fusion-pixel-font-10px-proportional-ttc": "sha256-6YAmQ/Q9syBsDwYIYjIm5NmQvStgKLKaJMMhsVQTGQ8=",
+  "fusion-pixel-font-10px-proportional-otc": "sha256-xvR/Wls1Ro2pAZna8PicZ4DSihGQ+vsw3F3034t/sYY=",
+  "fusion-pixel-font-10px-proportional-otf": "sha256-J6ZqpP7Mlfa2ht6YXopu+/eYBrccQdkzGdiQNJeRvMs=",
+  "fusion-pixel-font-10px-proportional-woff2": "sha256-ZKvESYfELEYTDUtdqqbsIQVX4pYFkuALmGsm164KUyU=",
+  "fusion-pixel-font-10px-proportional-bdf": "sha256-WjZ400J0gLbiJclasqTMJByiVq5xZBXS3aJ9isEWaQw=",
+  "fusion-pixel-font-10px-proportional-pcf": "sha256-jSYgaClFXCN8gvpfIWC3xlpoEMJftU7s/O2KdFWhIQg=",
+  "fusion-pixel-font-10px-monospaced-ttf": "sha256-UBsRoZr3DNdrYRtJXipOz7I1ucYD03xX12vVptiWEhY=",
+  "fusion-pixel-font-10px-monospaced-ttc": "sha256-Q3p+LMHCZEmjKTc/XNIUv6t7iCXVzPIrBunyzgR/IXs=",
+  "fusion-pixel-font-10px-monospaced-otc": "sha256-PWBrRRmyAwl9JZgecmkPbSnBWvTDeuMlERnK06/+nZs=",
+  "fusion-pixel-font-10px-monospaced-otf": "sha256-MOnNBBTjCu1+IiVS5KY97IgzqKNYcw5IiZH7MUkcY6o=",
+  "fusion-pixel-font-10px-monospaced-woff2": "sha256-GxnBSVilheobRWeodpLfazKYRUItLMG9HflaHLhKwgg=",
+  "fusion-pixel-font-10px-monospaced-bdf": "sha256-cKpd+eLuJrkNy+zdZHEzMUJJzEtOATjkspogAanMigE=",
+  "fusion-pixel-font-10px-monospaced-pcf": "sha256-TT8GIqJTem0a6tDRl2lmkVxIqMVLX9we719dXnRLKiU=",
+  "fusion-pixel-font-8px-proportional-ttf": "sha256-yEFc34idDMceJ5sdVBRg0HFslR3sQhY1FMTd3oHGU+U=",
+  "fusion-pixel-font-8px-proportional-ttc": "sha256-ZwB/NSIfFQGhMpPnAiIV1OZs5OAQA3YXYaE03A7zjr0=",
+  "fusion-pixel-font-8px-proportional-otc": "sha256-8Gm4FuYYYkSDmm6GQIFeEtlAAX6qWX8kR5bzMAOqhzo=",
+  "fusion-pixel-font-8px-proportional-otf": "sha256-r41F021jbDCftcN8m6o+i1EQkJoQKDcJlKoRTWoyob4=",
+  "fusion-pixel-font-8px-proportional-woff2": "sha256-X2BJe0MQmDaz+kDcFI6gOxZw+LcAbdrtunIMXsCQINc=",
+  "fusion-pixel-font-8px-proportional-bdf": "sha256-13136GT1LvFDo4qUwZX+76CsP2Hgr7k+RWoYl6xnG8g=",
+  "fusion-pixel-font-8px-proportional-pcf": "sha256-5X9ZIEz9efQeemvJMMwjQ4tkm2QWBxMAbbBUDnQPLQM=",
+  "fusion-pixel-font-8px-monospaced-ttf": "sha256-0bWY0fD75V0cLGDxZoIf7SQVeUNh9XvtzG96QEsm4D4=",
+  "fusion-pixel-font-8px-monospaced-ttc": "sha256-xh8N7qoEPP41fPVZ+nfdREh1zPNOVByOEPHM5A5x/a8=",
+  "fusion-pixel-font-8px-monospaced-otc": "sha256-3YgAv8sfD8oTkWNbs5fHEXZ6PzL+pNHa0OBO81DZ3Q0=",
+  "fusion-pixel-font-8px-monospaced-otf": "sha256-XK1mxJ+PmR/nLP20hjFu06zZt3M1s8RE9amFYUJVrOQ=",
+  "fusion-pixel-font-8px-monospaced-woff2": "sha256-cqWPZxxwfXlObjopRODKe0gYVmICC4Y7J/u91FybFEg=",
+  "fusion-pixel-font-8px-monospaced-bdf": "sha256-p0n+5YsvaDbPBT7k+3mTaJNMKm4mknPUmwjBy9O3WHc=",
+  "fusion-pixel-font-8px-monospaced-pcf": "sha256-3OBbEUDOFKDSQ6nNnGVCbQ6P0Zhh6wS6OsFByltcxFA="
+}
diff --git a/pkgs/data/fonts/fusion-pixel-font/update.py b/pkgs/data/fonts/fusion-pixel-font/update.py
new file mode 100644
index 000000000000..b222532c3791
--- /dev/null
+++ b/pkgs/data/fonts/fusion-pixel-font/update.py
@@ -0,0 +1,53 @@
+import argparse
+import base64
+import hashlib
+import itertools
+import json
+import sys
+
+import requests
+
+
+def clac_hash(url):
+    response = requests.get(url)
+    response.raise_for_status()
+
+    sha256 = hashlib.sha256(response.content).hexdigest()
+    base64_hash = base64.b64encode(bytes.fromhex(sha256)).decode("utf-8")
+    return base64_hash
+
+
+def generate_hashes(version):
+    fontSize = ["12px", "10px", "8px"]
+    fontStyle = ["proportional", "monospaced"]
+    fontType = ["ttf", "ttc", "otc", "otf", "woff2", "bdf", "pcf"]
+
+    targets = itertools.product(fontSize, fontStyle, fontType)
+    result = {}
+
+    for target in targets:
+        fontSize, fontStyle, fontType = target
+        flattened_target = f"fusion-pixel-font-{fontSize}-{fontStyle}-{fontType}"
+        url = f"https://github.com/TakWolf/fusion-pixel-font/releases/download/{version}/{flattened_target}-v{version}.zip"
+        print(f"Generating hash for {flattened_target}")
+        sha256 = clac_hash(url)
+        result[flattened_target] = f"sha256-{sha256}"
+    return result
+
+
+if __name__ == "__main__":
+    parser = argparse.ArgumentParser("Generate hashes for fusion-pixel-font")
+    parser.add_argument(
+        "-v", "--version", type=str, required=True, help="The version of the font to generate hashes for"
+    )
+    args = parser.parse_args()
+
+    try:
+        version = args.version
+        hashes = generate_hashes(version)
+        with open("hashes.json", "w") as f:
+            json.dump(hashes, f, indent=2)
+        print(f"Hashes for version {version} generated successfully.")
+    except Exception as e:
+        print(f"Error: {str(e)}")
+        sys.exit(1)
