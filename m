From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bore: mark broken on darwin
Date: Sat, 15 Jun 2024 22:27:08 +0000
Message-ID: <320147.patch.bbd3c9f6670e@nixpkgs.nixlore.dev>
In-Reply-To: <320147@nixpkgs.nixlore.dev>
References: <320147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320147/commits/bbd3c9f6670e870658c74cf568a28771b98966a4
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails at:
```
"in6_addr_union_(unnamed_at_/nix/store/4p9q5hhj339yijzxf8jll6li35ngpj2s-libSystem-11_0_0/include/netinet6/in6_h_153_2)" is not a valid Ident
```
---
 pkgs/tools/networking/bore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index abbbcc414751..f32e9ff7542c 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -46,5 +46,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.isc;
     maintainers = [ maintainers.delan ];
     mainProgram = "bore";
+    broken = stdenv.isDarwin; # bindgen fails on: "in6_addr_union_(...)" is not a valid Ident
   };
 }
