From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-unpinner: init at 2bc31d9
Date: Mon, 07 Oct 2024 18:11:05 +0000
Message-ID: <347145.patch.16eb3f992285@nixpkgs.nixlore.dev>
In-Reply-To: <347145@nixpkgs.nixlore.dev>
References: <347145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347145/commits/16eb3f9922853d97bc4240bdf190d53976ce2617
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-unpinner/package.nix | 66 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/an/android-unpinner/package.nix

diff --git a/pkgs/by-name/an/android-unpinner/package.nix b/pkgs/by-name/an/android-unpinner/package.nix
new file mode 100644
index 000000000000..51491656f397
--- /dev/null
+++ b/pkgs/by-name/an/android-unpinner/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, rich
+, rich-click
+, android-tools
+, aapt
+, apksigner
+, androidenv
+}:
+let
+  buildToolsVersion = "33.0.2";
+  build-tools = androidenv.composeAndroidPackages {
+    buildToolsVersions = [ buildToolsVersion ];
+  };
+  zipalign = "${build-tools.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/zipalign";
+in
+buildPythonPackage rec {
+  pname = "android-unpinner";
+  version = "2bc31d94c3fe296457e2d7bf2120220de16ca839";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "mitmproxy";
+    repo = "android-unpinner";
+    rev = version;
+    hash = "sha256-6EHd0CkJ1zlnjWUjDvYaehv3IfqlryKzOsxglPoZiog=";
+  };
+
+  propagatedBuildInputs = [ rich rich-click ];
+
+  patchPhase = ''
+    runHook prePatch
+
+    # use nixpkgs adb as opposed to vendored platform_tools adb
+    substituteInPlace android_unpinner/vendor/platform_tools/__init__.py \
+      --replace "{adb_binary}" ${lib.getExe' android-tools "adb"}
+
+    # replace build_tools too
+    substituteInPlace android_unpinner/vendor/build_tools/__init__.py \
+      --replace "aapt2_binary," "'${lib.getExe aapt}'," \
+      --replace "apksigner_binary," "'${lib.getExe apksigner}'," \
+      --replace "zipalign_binary," "'${zipalign}'," \
+      --replace 'here / "android-unpinner.jks"' "'${src}/android_unpinner/vendor/build_tools/android-unpinner.jks'"
+
+    # vendored gadgets
+    substituteInPlace android_unpinner/vendor/__init__.py \
+      --replace "Path(__file__).absolute().parent" "Path('${src}/android_unpinner/vendor')"
+
+    # vendored scripts
+    substituteInPlace android_unpinner/__main__.py \
+      --replace "Path(__file__).absolute().parent" "Path('${src}/android_unpinner')"
+
+    runHook postPatch
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/mitmproxy/android-unpinner";
+    description = "Android Certificate Pinning Unpinner";
+    longDescription = ''
+      Tool that removes certificate pinning from APKs without requiring root.
+    '';
+    license = with licenses; mit;
+    maintainers = with maintainers; [ mib ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d88c0f9dea..84bb40fd011e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1625,6 +1625,8 @@ with pkgs;
 
   amidst = callPackage ../tools/games/minecraft/amidst { };
 
+  android-unpinner = pkgs.python3Packages.callPackage ../by-name/an/android-unpinner/package.nix { };
+
   asar = callPackage ../tools/compression/asar { };
 
   askalono = callPackage ../tools/misc/askalono { };
