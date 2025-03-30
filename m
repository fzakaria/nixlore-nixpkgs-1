From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criu: 4.0 -> 4.1
Date: Sun, 30 Mar 2025 04:13:00 +0000
Message-ID: <394516.patch.4759e5b0b25b@nixpkgs.nixlore.dev>
In-Reply-To: <394516@nixpkgs.nixlore.dev>
References: <394516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394516/commits/4759e5b0b25bba2f5a0a1ba3170fd6184306addd
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/checkpoint-restore/criu/releases/tag/v4.1

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/cr/criu/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index ea0478428dcc..728a1ad28939 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -11,6 +11,7 @@
   libpaper,
   libnl,
   libcap,
+  libuuid,
   libnet,
   pkg-config,
   iproute2,
@@ -28,13 +29,13 @@
 
 stdenv.mkDerivation rec {
   pname = "criu";
-  version = "4.0";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "checkpoint-restore";
     repo = "criu";
     rev = "v${version}";
-    hash = "sha256-D16s6pGWHWRLvub7foG3Vbzw2hoU4p1VeHt7ymL5hlw=";
+    hash = "sha256-Z4prbaPYRdN/fPdBwDz7D3/gKybh2ulA3UM1LZGeAK0=";
   };
 
   enableParallelBuilding = true;
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     asciidoc
     xmlto
     libpaper
+    libuuid
     docbook_xsl
     which
     makeWrapper
