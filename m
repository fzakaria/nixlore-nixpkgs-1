From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coredns: fix build after making vendor immutable
Date: Tue, 07 Nov 2023 15:10:34 +0000
Message-ID: <266075.patch.60599baafeb0@nixpkgs.nixlore.dev>
In-Reply-To: <266075@nixpkgs.nixlore.dev>
References: <266075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266075/commits/60599baafeb0bb00c040a7fd8c33a061ec85062a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index c5e3a9445557..834aa7808fa6 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -43,8 +43,7 @@ in buildGoModule rec {
   '';
 
   preBuild = ''
-    chmod -R u+w vendor
-    mv -t . vendor/go.{mod,sum} vendor/plugin.cfg
+    cp -t . vendor/go.{mod,sum} vendor/plugin.cfg
 
     GOOS= GOARCH= go generate
   '';
