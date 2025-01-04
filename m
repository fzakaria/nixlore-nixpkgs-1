From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] wezterm: add unstableGitUpdater as passthru.updateScript
Date: Sat, 04 Jan 2025 12:00:22 +0000
Message-ID: <370838.patch.22295e97fcf6@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838/commits/22295e97fcf67256baa830672a6934ccfaa07564
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index e00f8ede1e05..aa08edeb2bda 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -24,6 +24,7 @@
   runCommand,
   vulkan-loader,
   fetchpatch2,
+  unstableGitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "wez";
     repo = "wezterm";
-    rev = version;
+    rev = "5046fc225992db6ba2ef8812743fadfdfe4b184a";
     fetchSubmodules = true;
     hash = "sha256-Az+HlnK/lRJpUSGm5UKyma1l2PaBKNCGFiaYnLECMX8=";
   };
@@ -181,6 +182,11 @@ rustPlatform.buildRustPackage rec {
       # the test is commented out in nixos/tests/terminal-emulators.nix
       #terminal-emulators = nixosTests.terminal-emulators.wezterm;
     };
+
+    # upstream tags are composed with timestamp+commit, e.g.:
+    # 20240203-110809-5046fc22
+    # doesn't make much sense if we are following unstable
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
   };
 
   meta = with lib; {
