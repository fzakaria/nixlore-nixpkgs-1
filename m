From: "David Flanagan" <david@rawkode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ostree: 2024.4 -> 2024.8
Date: Mon, 04 Nov 2024 08:10:21 +0000
Message-ID: <353599.patch.76c8e15a8ae9@nixpkgs.nixlore.dev>
In-Reply-To: <353599@nixpkgs.nixlore.dev>
References: <353599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353599/commits/76c8e15a8ae9e8df62cdd230491d7fb1a4faa932
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ostree 2024.4 with curl 8.10.0 do not work, breaking
many downstrteam packages; such as flatpaks

https://github.com/ostreedev/ostree/issues/3299
---
 pkgs/tools/misc/ostree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ostree/default.nix b/pkgs/tools/misc/ostree/default.nix
index a3fda662614e..fd09015f67c7 100644
--- a/pkgs/tools/misc/ostree/default.nix
+++ b/pkgs/tools/misc/ostree/default.nix
@@ -41,13 +41,13 @@ let
   ]);
 in stdenv.mkDerivation rec {
   pname = "ostree";
-  version = "2024.4";
+  version = "2024.8";
 
   outputs = [ "out" "dev" "man" "installedTests" ];
 
   src = fetchurl {
     url = "https://github.com/ostreedev/ostree/releases/download/v${version}/libostree-${version}.tar.xz";
-    sha256 = "sha256-Y8kZCCEzOsc3Pg2SPkwnZrJevc/fTvtEy1koxlidn8s=";
+    sha256 = "sha256-4hNuEWZp8RT/c0nxLimfY8C+znM0UWSUFKjc2FuGPD8=";
   };
 
 
