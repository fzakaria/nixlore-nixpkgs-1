From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synlig: broken after yosys 0.38
Date: Sun, 09 Jun 2024 17:50:48 +0000
Message-ID: <318592.patch.c6a7d7a0cd78@nixpkgs.nixlore.dev>
In-Reply-To: <318592@nixpkgs.nixlore.dev>
References: <318592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318592/commits/c6a7d7a0cd78b44b0d3ca2ec880feb32101c5725
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synlig is currently not compaetible with newer versions of Yosys,
so marking it broken to allow #297531 to proceed.
---
 pkgs/development/compilers/yosys/plugins/synlig.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/yosys/plugins/synlig.nix b/pkgs/development/compilers/yosys/plugins/synlig.nix
index 665421af21f3..0c6fc5e3f89e 100644
--- a/pkgs/development/compilers/yosys/plugins/synlig.nix
+++ b/pkgs/development/compilers/yosys/plugins/synlig.nix
@@ -97,5 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     license     = licenses.asl20;
     maintainers = with maintainers; [ hzeller ];
     platforms   = platforms.all;
+    broken      = versionAtLeast yosys.version "0.39";
   };
 })
