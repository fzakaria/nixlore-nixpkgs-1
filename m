From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder: Install the systemd unit again
Date: Thu, 24 Oct 2024 14:27:22 +0000
Message-ID: <350956.patch.46abff06a79a@nixpkgs.nixlore.dev>
In-Reply-To: <350956@nixpkgs.nixlore.dev>
References: <350956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350956/commits/46abff06a79af86b0edddd1503b78d99468b160e
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/gpu-screen-recorder/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
index 3df7380579eb..cc407d84f429 100644
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/default.nix
@@ -59,11 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    # Install the upstream systemd unit
+    (lib.mesonBool "systemd" true)
     # Enable Wayland support
     (lib.mesonBool "portal" true)
     # Handle by the module
     (lib.mesonBool "capabilities" false)
-    (lib.mesonBool "systemd" false)
     (lib.mesonBool "nvidia_suspend_fix" false)
   ];
 
