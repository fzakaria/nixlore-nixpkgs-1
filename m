From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: 9.0.1 -> 9.0.2
Date: Thu, 14 Dec 2023 22:12:40 +0000
Message-ID: <274314.patch.e724edded19b@nixpkgs.nixlore.dev>
In-Reply-To: <274314@nixpkgs.nixlore.dev>
References: <274314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274314/commits/e724edded19bbf92649eebbe9738606550f71873
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-47235 (crash of bgpd on malformed multi-protocol bgp
message).

Some other notable fixes:

    ospfd: Fix infinite loop when listing OSPF interfaces
    zebra: Prevent null pointer dereference

Full list of changes: https://frrouting.org/release/9.0.2/

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/servers/frr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index 2186e1fc89e3..2021a8c9f67a 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -85,13 +85,13 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
 
 stdenv.mkDerivation rec {
   pname = "frr";
-  version = "9.0.1";
+  version = "9.0.2";
 
   src = fetchFromGitHub {
     owner = "FRRouting";
     repo = pname;
     rev = "${pname}-${version}";
-    hash = "sha256-o0AVx7sDRowQz6NpKPQThC8NcGA3QN8xFzfE0k4AIVg=";
+    hash = "sha256-shubNBTZFN6osHmel3uKKkBTloC360lgpuRVYemlPic=";
   };
 
   nativeBuildInputs = [
