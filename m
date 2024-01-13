From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.systemd: mark broken for musl
Date: Sat, 13 Jan 2024 14:20:13 +0000
Message-ID: <280742.patch.7fdf5767c809@nixpkgs.nixlore.dev>
In-Reply-To: <280742@nixpkgs.nixlore.dev>
References: <280742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280742/commits/7fdf5767c8091d75a44c04ea7f6c7d3d8590f5d3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/280738

Co-authored-by: @PedroHLC
---
 pkgs/os-specific/linux/systemd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4a8053707f24..89d120f99b9e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -790,8 +790,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+    # Musl is broken for systemd at 2024-01-13, tracking issue:
+    # https://github.com/NixOS/nixpkgs/issues/280738
     # https://github.com/systemd/systemd/issues/20600#issuecomment-912338965
-    broken = stdenv.hostPlatform.isStatic;
+    broken = stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isMusl;
     priority = 10;
     maintainers = with maintainers; [ flokli kloenk ];
   };
