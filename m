From: "Ryota" <rytswd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-advanced-masks: init at 1.1.0
Date: Fri, 21 Mar 2025 02:59:10 +0000
Message-ID: <391725.patch.f96ecb9faf2b@nixpkgs.nixlore.dev>
In-Reply-To: <391725@nixpkgs.nixlore.dev>
References: <391725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391725/commits/f96ecb9faf2b44f3c1b45702a93e2f1cd8242a1f
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../obs-studio/plugins/obs-advanced-masks.nix | 43 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 2eca00244349..f867e31e74cc 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -16,6 +16,8 @@
 
   obs-3d-effect = callPackage ./obs-3d-effect.nix { };
 
+  obs-advanced-masks = callPackage ./obs-advanced-masks { };
+
   obs-backgroundremoval = callPackage ./obs-backgroundremoval { };
 
   obs-color-monitor = qt6Packages.callPackage ./obs-color-monitor.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
new file mode 100644
index 000000000000..764ebfb70f2a
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-advanced-masks";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-advanced-masks";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NtmOWKk3eZeRa3TvclZpg4sj8lbOoY8hUhxs1z6kEW4=";
+  };
+
+  buildInputs = [
+    obs-studio
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postInstall = ''
+    rm -rf "$out/share"
+    mkdir -p "$out/share/obs"
+    mv "$out/data/obs-plugins" "$out/share/obs"
+    rm -rf "$out/obs-plugins" "$out/data"
+  '';
+
+  meta = {
+    description = "Advanced Masking Plugin for OBS";
+    homepage = "https://github.com/FiniteSingularity/obs-advanced-masks";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ rytswd ];
+    mainProgram = "obs-advanced-masks";
+    platforms = lib.platforms.linux;
+  };
+}
