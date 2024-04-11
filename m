From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/steam: enable hashed certs
Date: Thu, 11 Apr 2024 02:32:21 +0000
Message-ID: <303265.patch.8088c78fba4d@nixpkgs.nixlore.dev>
In-Reply-To: <303265@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265/commits/8088c78fba4d21ade61b1edc850fdaba0f537e49
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 2ee464dc22d3..2826a9f40c48 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -201,6 +201,9 @@ in {
 
     hardware.steam-hardware.enable = true;
 
+    # Some games require hashed certificates
+    security.pki.useHashedCertificates = true;
+
     environment.systemPackages = [
       cfg.package
       cfg.package.run
