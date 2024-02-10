From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ir.lv2: fix build with gcc 13
Date: Sat, 10 Feb 2024 21:55:42 +0000
Message-ID: <287882.patch.f0967e9ae0be@nixpkgs.nixlore.dev>
In-Reply-To: <287882@nixpkgs.nixlore.dev>
References: <287882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287882/commits/f0967e9ae0bedc95a17f30dcd45e357d41a75f90
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd720a1050f3f1a463f90d5179d0b8c1e9908640)
---
 pkgs/applications/audio/ir.lv2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
index e96cb939639d..90b816d1290d 100644
--- a/pkgs/applications/audio/ir.lv2/default.nix
+++ b/pkgs/applications/audio/ir.lv2/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [  pkg-config ];
 
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
   postBuild = "make convert4chan";
 
   installPhase = ''
