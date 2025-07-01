From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: fix autorotation when IIO module is enabled
Date: Tue, 01 Jul 2025 15:28:35 +0000
Message-ID: <421532.patch.864ffcd1e159@nixpkgs.nixlore.dev>
In-Reply-To: <421532@nixpkgs.nixlore.dev>
References: <421532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421532/commits/864ffcd1e159537d8756ec0434d5be492981a06f
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 6 requires the `qtsensors` package to be installed in order
for autorotation to work correctly. Simply enabling the IIO module
is not sufficient, although it's also required. Both are required
for autorotation to work correctly.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 8d668236bff6..552c6bfd1d51 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -176,6 +176,10 @@ in
             krdp
             xwaylandvideobridge # exposes Wayland windows to X11 screen capture
           ]
+          ++ lib.optionals config.hardware.sensor.iio.enable [
+            # This is required for autorotation in Plasma 6
+            qtsensors
+          ]
           ++ lib.optionals config.services.flatpak.enable [
             # Since PackageKit Nix support is not there yet,
             # only install discover if flatpak is enabled.
