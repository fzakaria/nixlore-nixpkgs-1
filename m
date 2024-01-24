From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/knot: allow specifying the `clear` section
Date: Wed, 24 Jan 2024 13:49:36 +0000
Message-ID: <283510.patch.a9901a636d3a@nixpkgs.nixlore.dev>
In-Reply-To: <283510@nixpkgs.nixlore.dev>
References: <283510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283510/commits/a9901a636d3ab888c2b79499e2090c10d49257d0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added in 3.3.4.  I'm not sure if it will be useful with NixOS
services, but I added it in the usual way anyway.

(cherry picked from commit 7f979aeb86f2b3a31e02f06ce25496ebaaa2db38)
---
 nixos/modules/services/networking/knot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index 4f6ac945cf97..54aaf4e6fe67 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -44,6 +44,7 @@ let
         ++ [ (sec_list_fa "id" nix_def "template") ]
         ++ [ (sec_list_fa "domain" nix_def "zone") ]
         ++ [ (sec_plain nix_def "include") ]
+        ++ [ (sec_plain nix_def "clear") ]
       );
 
     # A plain section contains directly attributes (we don't really check that ATM).
