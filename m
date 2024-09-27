From: "Jack Wiseman" <40647382+jackwiseman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixlet: init at 0.33.5
Date: Fri, 27 Sep 2024 04:43:08 +0000
Message-ID: <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
In-Reply-To: <344798@nixpkgs.nixlore.dev>
References: <344798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344798/commits/1a2038b4483b0ec63836e3ba8cf729c4fad085a3
X-GitHub-Login: jackwiseman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixlet/package.nix | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixlet/package.nix

diff --git a/pkgs/by-name/pi/pixlet/package.nix b/pkgs/by-name/pi/pixlet/package.nix
new file mode 100644
index 000000000000..983840a8579d
--- /dev/null
+++ b/pkgs/by-name/pi/pixlet/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  libwebp,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pixlet";
+  version = "0.33.5";
+
+  src = fetchFromGitHub {
+    owner = "tidbyt";
+    repo = "pixlet";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xRvIyV26L9aJpyN2jPAi3esWxVJhRU+zDCF9cOED2vw=";
+  };
+
+  vendorHash = "sha256-SbdZylgQJenAAT5kOCPT0mdCs3H/1t1giiiQRB4D0Zo=";
+
+  frontend = buildNpmPackage {
+    inherit pname version src;
+
+    npmDepsHash = "sha256-FTXgswfHVzan5wIiUJziB7VFhyBPurvswogJ8y8sVuk=";
+
+    installPhase = ''
+      cp -r dist $out
+    '';
+  };
+
+  # inject frontend build into go embed
+  patchPhase = ''
+    runHook prePatch
+
+    rm -rf dist
+    cp -r ${frontend} dist
+
+    runHook postPatch
+  '';
+
+  checkFlags =
+    let
+      skipTests = [
+        "TestInitHTTP"
+        "TestIsInRepo"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skipTests}$" ];
+
+  buildInputs = [
+    libwebp
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $GOPATH/bin/pixlet $out/bin/
+  '';
+
+  meta = {
+    homepage = "https://github.com/tidbyt/pixlet";
+    changelog = "https://github.com/tidbyt/pixlet/releases/tag/v${version}";
+    description = "Build apps for pixel-based displays";
+    maintainers = with lib.maintainers; [ jackwiseman ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "pixlet";
+  };
+}
