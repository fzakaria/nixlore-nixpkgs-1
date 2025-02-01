From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daq: fix build for gcc 14
Date: Sat, 01 Feb 2025 18:12:19 +0000
Message-ID: <378597.patch.75c3ecc5d2e2@nixpkgs.nixlore.dev>
In-Reply-To: <378597@nixpkgs.nixlore.dev>
References: <378597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378597/commits/75c3ecc5d2e27a9a239081446216cf9048a57d76
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bandage on an out of date package.

fixes #372356

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/da/daq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/daq/package.nix b/pkgs/by-name/da/daq/package.nix
index 40401df9ba88..40e7fec92598 100644
--- a/pkgs/by-name/da/daq/package.nix
+++ b/pkgs/by-name/da/daq/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     "--with-dnet-libraries=${libdnet}/lib"
   ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
   meta = {
     description = "Data AcQuisition library (DAQ), for packet I/O";
     mainProgram = "daq-modules-config";
