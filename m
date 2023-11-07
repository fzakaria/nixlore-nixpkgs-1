From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ncdns: fix vendor after making it immutable
Date: Tue, 07 Nov 2023 15:10:35 +0000
Message-ID: <266075.patch.6978a16e28c9@nixpkgs.nixlore.dev>
In-Reply-To: <266075@nixpkgs.nixlore.dev>
References: <266075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266075/commits/6978a16e28c9ba6f717f9c85872faca73c800cb7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/ncdns/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
index 37d4b596d244..0d00084c9fff 100644
--- a/pkgs/servers/dns/ncdns/default.nix
+++ b/pkgs/servers/dns/ncdns/default.nix
@@ -85,8 +85,7 @@ buildGoModule {
   '';
 
   preBuild = ''
-    chmod -R u+w vendor
-    mv -t . vendor/go.{mod,sum}
+    cp -t . vendor/go.{mod,sum}
   '';
 
   preCheck = ''
