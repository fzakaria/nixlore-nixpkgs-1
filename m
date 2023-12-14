From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: 8.5.3 -> 8.5.4
Date: Thu, 14 Dec 2023 08:33:27 +0000
Message-ID: <274176.patch.5fa26d162b3b@nixpkgs.nixlore.dev>
In-Reply-To: <274176@nixpkgs.nixlore.dev>
References: <274176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274176/commits/5fa26d162b3b156a6e699c5e9e151516c39532ac
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-47235 (crash of bgpd on malformed multi-protocol bgp message).

Some other notable fixes:
- ospfd: Fix infinite loop when listing OSPF interfaces
- zebra: Prevent null pointer dereference

Full list of changes: https://frrouting.org/release/8.5.4/

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/servers/frr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index 73c7c00e8dd7..9b6b2400c483 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation rec {
   pname = "frr";
-  version = "8.5.3";
+  version = "8.5.4";
 
   src = fetchFromGitHub {
     owner = "FRRouting";
     repo = pname;
     rev = "${pname}-${version}";
-    hash = "sha256-icqZ4a0q4tzgW5O4QEpxzRfVo+UGBL15310DdBnVPF4=";
+    hash = "sha256-cOVK7bRhjbnyIaUWnk3ZyzQCg8N0e40EhfQ3Z6Isy8M=";
   };
 
   nativeBuildInputs = [
