From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vod: fix libxml 2.14 compat
Date: Wed, 25 Jun 2025 02:34:41 +0000
Message-ID: <419759.patch.ba16255219a2@nixpkgs.nixlore.dev>
In-Reply-To: <419759@nixpkgs.nixlore.dev>
References: <419759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419759/commits/ba16255219a22cb6671ffdba15c8d7f51dec0034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recovery attribute of the struct has been made deprecated.
---
 pkgs/servers/http/nginx/modules.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index b9dd155780cd..12cdebef87ab 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -1026,10 +1026,12 @@ let
         owner = "kaltura";
         repo = "nginx-vod-module";
         rev = "1.33";
-        hash = "sha256-xcdbaogJV/vSzFfP55uK2+zw3zF5j9AHaJI0QItTSss=";
+        hash = "sha256-pForXU1VBxa4F3F7xK+DJtMKC4wgcykJImlQjxz5GnE=";
         postFetch = ''
           substituteInPlace $out/vod/media_set.h \
             --replace "MAX_CLIPS (128)" "MAX_CLIPS (1024)"
+          substituteInPlace $out/vod/subtitle/dfxp_format.c \
+            --replace-fail '(!ctxt->wellFormed && !ctxt->recovery))' '!ctxt->wellFormed)'
         '';
       };
 
