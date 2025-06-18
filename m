From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-session: add orca (screen reader) support
Date: Wed, 18 Jun 2025 13:31:27 +0000
Message-ID: <417847.patch.d22ec36762c5@nixpkgs.nixlore.dev>
In-Reply-To: <417847@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847/commits/d22ec36762c59a1f45dbcbb00d3f8ae30e641058
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable `ORCA` is used to specify the path to the
executable binary of orca. If left empty, it defaults to `/usr/bin/orca`
which is not available on NixOS. Setting it to "orca" means that the
executable will be picked up from $PATH.

We can hardcode the path for `ORCA` like we do with `XDP_COSMIC` but
that would introduce an _unnecessary_ dependency, which we would like to
avoid. The support for orca in the COSMIC session on NixOS will be
handled by the NixOS module. Everyone else (non-NixOS-module users)
should have support for orca as long as the executable can be found in
their system's $PATH.
---
 pkgs/by-name/co/cosmic-session/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 0f605f183615..13116e329ed9 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -50,7 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
-  env.XDP_COSMIC = "${xdg-desktop-portal-cosmic}/libexec/xdg-desktop-portal-cosmic";
+  env = {
+    XDP_COSMIC = lib.getExe xdg-desktop-portal-cosmic;
+    ORCA = "orca"; # get orca from $PATH
+  };
 
   passthru = {
     providedSessions = [ "cosmic" ];
