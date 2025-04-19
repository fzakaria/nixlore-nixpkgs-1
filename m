From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] traefik: enable nix-update-script
Date: Sat, 19 Apr 2025 16:26:44 +0000
Message-ID: <400112.patch.6826c47b073d@nixpkgs.nixlore.dev>
In-Reply-To: <400112@nixpkgs.nixlore.dev>
References: <400112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400112/commits/6826c47b073d9b80d598886f72f28d9e6cb97bc9
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 7c387a754035..e2842ed056bd 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -3,6 +3,7 @@
   fetchzip,
   buildGo124Module,
   nixosTests,
+  nix-update-script,
 }:
 
 buildGo124Module rec {
@@ -39,6 +40,8 @@ buildGo124Module rec {
     inherit (nixosTests) traefik;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://traefik.io";
     description = "Modern reverse proxy";
