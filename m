From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane-backends: more accurate systemd support check
Date: Sun, 01 Jun 2025 12:55:28 +0000
Message-ID: <412937.patch.b86e00278243@nixpkgs.nixlore.dev>
In-Reply-To: <412937@nixpkgs.nixlore.dev>
References: <412937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412937/commits/b86e00278243ee39e1c48ed18cee83d2f13bd9b5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As opposed to conditioning it on isLinux.
---
 pkgs/applications/graphics/sane/backends/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 2777e107511a..da5ebb101fc2 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -18,6 +18,7 @@
   net-snmp,
   curl,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   libxml2,
   poppler,
   gawk,
@@ -111,6 +112,8 @@ stdenv.mkDerivation rec {
       libieee1284
       libv4l
       net-snmp
+    ]
+    ++ lib.optionals withSystemd [
       systemd
     ];
 
