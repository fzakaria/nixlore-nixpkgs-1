From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: add free.fr source mirror
Date: Fri, 24 May 2024 21:52:29 +0000
Message-ID: <314400.patch.7d5ac5ce9553@nixpkgs.nixlore.dev>
In-Reply-To: <314400@nixpkgs.nixlore.dev>
References: <314400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314400/commits/7d5ac5ce9553372a445be60bf310709ef64c8b99
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is verified by internet archive:
<https://web.archive.org/web/20240416071123/https://miniupnp.tuxfamily.org/>

for at least 24h the miniupnp.tuxfamily.org mirror has been unreachable.
---
 pkgs/tools/networking/miniupnpc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index f9b8f0c536fa..0b766ea87227 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
   version = "2.2.7";
 
   src = fetchurl {
-    url = "https://miniupnp.tuxfamily.org/files/${pname}-${version}.tar.gz";
+    urls = [
+      "https://miniupnp.tuxfamily.org/files/${pname}-${version}.tar.gz"
+      "http://miniupnp.free.fr/files/${pname}-${version}.tar.gz"
+    ];
     sha256 = "sha256-sMOicFaED9DskyilqbrD3F4OxtLoczNJz1d7CqHnCsE=";
   };
 
