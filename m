From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xteve: mark broken on darwin
Date: Fri, 27 Jun 2025 07:35:05 +0000
Message-ID: <420458.patch.9f670f44bcca@nixpkgs.nixlore.dev>
In-Reply-To: <420458@nixpkgs.nixlore.dev>
References: <420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420458/commits/9f670f44bcca035d477cf79d42486241462e6ee6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xteve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xteve/package.nix b/pkgs/by-name/xt/xteve/package.nix
index 39c60136d205..9281d3e3f4ad 100644
--- a/pkgs/by-name/xt/xteve/package.nix
+++ b/pkgs/by-name/xt/xteve/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -23,5 +24,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ nrhelmi ];
     mainProgram = "xteve";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
