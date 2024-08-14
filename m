From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] root: enable mathmore
Date: Wed, 14 Aug 2024 15:37:21 +0000
Message-ID: <334647.patch.acf84ed7636f@nixpkgs.nixlore.dev>
In-Reply-To: <334647@nixpkgs.nixlore.dev>
References: <334647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334647/commits/acf84ed7636f09eeea02da7ff7e997d03e90283b
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mathmore` part of ROOT it the part of ROOT math that depends on the
GNU Scientific Library (GSL). Since the GSL is already in the list of
inputs, it should be harmless to enable this feature set. This will
benefit RooFit in particular, wich uses the numeric integrators from the
GSL that are wrapped in mathmore.
---
 pkgs/applications/science/misc/root/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index c3f0148608fd..fd998f732818 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -165,6 +165,7 @@ stdenv.mkDerivation rec {
     "-Dfail-on-missing=ON"
     "-Dfitsio=OFF"
     "-Dgnuinstall=ON"
+    "-Dmathmore=ON"
     "-Dmysql=OFF"
     "-Dpgsql=OFF"
     "-Dsqlite=OFF"
