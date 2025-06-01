From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: use udev, not systemd
Date: Sun, 01 Jun 2025 08:51:37 +0000
Message-ID: <412872.patch.9dd3a1517956@nixpkgs.nixlore.dev>
In-Reply-To: <412872@nixpkgs.nixlore.dev>
References: <412872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412872/commits/9dd3a15179567b56342bf6fafc86c0cef1f69f6b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the comment indicated, the only part of systemd that was used is
udev.  This should decrease the closure size, and also do the right
thing on platforms with different udev implementations.
---
 pkgs/by-name/li/libcamera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 323d49b427c3..04b035e542ad 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -16,7 +16,7 @@
   doxygen,
   python3,
   python3Packages,
-  systemd, # for libudev
+  udev,
   libpisp,
   withTracing ? lib.meta.availableOn stdenv.hostPlatform lttng-ust,
   lttng-ust, # withTracing
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
       libdrm
 
       # hotplugging
-      systemd
+      udev
 
       # pycamera
       python3Packages.pybind11
