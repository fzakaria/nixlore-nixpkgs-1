From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sway: fix Nvidia warning
Date: Sat, 11 Jan 2025 07:52:09 +0000
Message-ID: <372855.patch.03b5879e7f4f@nixpkgs.nixlore.dev>
In-Reply-To: <372855@nixpkgs.nixlore.dev>
References: <372855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372855/commits/03b5879e7f4fbc92eacb60e1761e7ff436a58cc5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 6f2bb5c2fba0..83fc3825b819 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -117,10 +117,7 @@ in
           lib.mkIf
             (
               (lib.elem "nvidia" config.services.xserver.videoDrivers)
-              && !config.hardware.nvidia.open
-              && (lib.versionOlder "551" (
-                lib.versions.major (lib.getVersion config.hardware.nvidia.package)
-              ))
+              && (lib.versionOlder (lib.versions.major (lib.getVersion config.hardware.nvidia.package)) "551")
             )
             [
               "Using Sway with Nvidia driver version <= 550 may result in a broken system. Configure hardware.nvidia.package to use a newer version."
