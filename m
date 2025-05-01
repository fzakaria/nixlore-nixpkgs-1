From: "Myned" <dev@bjork.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaynotificationcenter: 0.10.1 -> 0.11.0
Date: Thu, 01 May 2025 00:52:25 +0000
Message-ID: <403188.patch.508af1e8664c@nixpkgs.nixlore.dev>
In-Reply-To: <403188@nixpkgs.nixlore.dev>
References: <403188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403188/commits/508af1e8664cb9de811625d1d4d6903af5132ddf
X-GitHub-Login: myned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaynotificationcenter/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index 74f631876189..91e3b871cfa3 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -26,6 +26,7 @@
   python3,
   scdoc,
   vala,
+  wayland-scanner,
   xvfb-run,
   sassc,
   pantheon,
@@ -33,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "SwayNotificationCenter";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-SR3FfEit50y4XSCLh3raUoigRNXpxh0mk4qLhQ/FozM=";
+    hash = "sha256-kRawYbBLVx0ie4t7tChkA8QJShS83fUcGrJSKkxBy8Q=";
   };
 
   # build pkg-config is required to locate the native `scdoc` input
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     librsvg
     pantheon.granite
     # systemd # ends with broken permission
+    wayland-scanner
   ];
 
   postPatch = ''
