From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 15:02:16 +0000
Message-ID: <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
In-Reply-To: <387029@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029/commits/aa8fe453981f38a286025e2c780ce15c5c0810a4
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 pkgs/by-name/hd/hddfancontrol/package.nix     | 59 +++++++++++++------
 2 files changed, 43 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index f6578de089f2..5bd7048757b8 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -528,6 +528,8 @@
 
 - `services.avahi.ipv6` now defaults to true.
 
+- hddfancontrol has been updated to major release 2. See the [migration guide](https://github.com/desbma/hddfancontrol/tree/master?tab=readme-ov-file#migrating-from-v1x), as there are breaking changes.
+
 - The Home Assistant module has new options {option}`services.home-assistant.blueprints.automation`, `services.home-assistant.blueprints.script`, and {option}`services.home-assistant.blueprints.template` that allow for the declarative installation of [blueprints](https://www.home-assistant.io/docs/blueprint/) into the appropriate configuration directories.
 
 - For matrix homeserver Synapse we are now following the upstream recommendation to enable jemalloc as the memory allocator by default.
diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
index 1f6770731f0f..7d9677acc9db 100644
--- a/pkgs/by-name/hd/hddfancontrol/package.nix
+++ b/pkgs/by-name/hd/hddfancontrol/package.nix
@@ -1,45 +1,68 @@
 {
   lib,
-  python3Packages,
+  rustPlatform,
   fetchFromGitHub,
   hddtemp,
   hdparm,
   smartmontools,
   nixosTests,
+  makeWrapper,
+  installShellFiles,
 }:
-
-python3Packages.buildPythonPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hddfancontrol";
-  version = "1.5.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "desbma";
-    repo = pname;
-    rev = version;
-    sha256 = "0b2grf98qnikayn18xll01dkm5pjpcjxdffgx1nyw9s0gqig8dg0";
+    repo = "hddfancontrol";
+    tag = finalAttrs.version;
+    hash = "sha256-QckNS1IT2GorCYRgVX5B0VY5Rf5U6pHa1uSqzz8ctgE=";
   };
 
-  propagatedBuildInputs = [
-    python3Packages.python-daemon
-    hddtemp
-    hdparm
-    smartmontools
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-drOWc00zqkR2sep1aoAe3urZeA31zM0sUUGW6oDojOM=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
   ];
 
+  postBuild = ''
+    mkdir -p target/man
+    cargo run --features gen-man-pages -- target/man
+  '';
+
   postInstall = ''
     mkdir -p $out/etc/systemd/system
     substitute systemd/hddfancontrol.service $out/etc/systemd/system/hddfancontrol.service \
-        --replace /usr/bin/hddfancontrol $out/bin/hddfancontrol
+      --replace-fail /usr/bin/hddfancontrol $out/bin/hddfancontrol
     sed -i -e '/EnvironmentFile=.*/d' $out/etc/systemd/system/hddfancontrol.service
+
+    cd target/man
+    installManPage hddfancontrol-daemon.1 hddfancontrol-pwm-test.1 hddfancontrol.1
   '';
 
-  passthru.tests = { inherit (nixosTests) hddfancontrol; };
+  postFixup = ''
+    wrapProgram $out/bin/hddfancontrol \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          hddtemp
+          hdparm
+          smartmontools
+        ]
+      }
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Dynamically control fan speed according to hard drive temperature on Linux";
+    changelog = "https://github.com/desbma/hddfancontrol/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/desbma/hddfancontrol";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ benley ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      benley
+      philipwilk
+    ];
     mainProgram = "hddfancontrol";
   };
-}
+})
