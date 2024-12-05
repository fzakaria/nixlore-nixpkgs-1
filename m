From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpupower: add `which` to nativeBuildInputs
Date: Thu, 05 Dec 2024 11:08:10 +0000
Message-ID: <362044.patch.bd3ea645591c@nixpkgs.nixlore.dev>
In-Reply-To: <362044@nixpkgs.nixlore.dev>
References: <362044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362044/commits/bd3ea645591cd61e8140067b459e974f756b528a
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux >= 6.13 requires this.
---
 pkgs/os-specific/linux/cpupower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index f714ce54dd58..f811455f8a62 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -1,10 +1,10 @@
-{ lib, stdenv, buildPackages, kernel, pciutils, gettext }:
+{ lib, stdenv, buildPackages, kernel, pciutils, gettext, which }:
 
 stdenv.mkDerivation {
   pname = "cpupower";
   inherit (kernel) version src patches;
 
-  nativeBuildInputs = [ gettext ];
+  nativeBuildInputs = [ gettext which ];
   buildInputs = [ pciutils ];
 
   postPatch = ''
