From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] appstream: fix cross
Date: Fri, 19 Apr 2024 06:22:43 +0000
Message-ID: <305241.patch.11dd670459fb@nixpkgs.nixlore.dev>
In-Reply-To: <305241@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241/commits/11dd670459fb21021a05cc01f313b98a710b755e
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index b2b1e40576ea..a24c85ab2092 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -29,6 +29,7 @@
 , pango
 , librsvg
 , systemd
+, appstream
 , nixosTests
 , testers
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
@@ -79,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     gperf
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    # TODO(Mindavi): Probably should be done for _all_ cross cases?
+    appstream
     mesonEmulatorHook
   ];
 
