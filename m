From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/darkhttpd: fix comment on how to listen on all interfaces
Date: Sun, 03 Nov 2024 14:32:42 +0000
Message-ID: <353402.patch.a3c7995a04d5@nixpkgs.nixlore.dev>
In-Reply-To: <353402@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402/commits/a3c7995a04d5a98962310d139b5cc139fb3a9ec4
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to have ever been intended, it was probably caused by
the same parsing issue as described in commit abdadde8a2fc4a5a2643a81eba97e39301efcaae

Listening on [::] makes darkhttpd see IPv4 connections under ::ffff:a.b.c.d
---
 nixos/modules/services/web-servers/darkhttpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
index a1583e732314..6f4046aa7459 100644
--- a/nixos/modules/services/web-servers/darkhttpd.nix
+++ b/nixos/modules/services/web-servers/darkhttpd.nix
@@ -31,7 +31,7 @@ in {
       type = str;
       description = ''
         Address to listen on.
-        Pass `all` to listen on all interfaces.
+        Pass `::` to listen on all interfaces.
       '';
     };
 
