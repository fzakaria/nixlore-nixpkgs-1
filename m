From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xmpp-bridge: mark broken for Darwin
Date: Sun, 17 Nov 2024 22:07:03 +0000
Message-ID: <356820.patch.664360c45895@nixpkgs.nixlore.dev>
In-Reply-To: <356820@nixpkgs.nixlore.dev>
References: <356820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356820/commits/664360c45895506b6e57ae89d345e9e04b62669f
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never built for Darwin:

src/security.c:48:9: error: call to undeclared function 'setresgid'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
---
 pkgs/by-name/xm/xmpp-bridge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmpp-bridge/package.nix b/pkgs/by-name/xm/xmpp-bridge/package.nix
index ed11cccfeab5..b30f06717aaf 100644
--- a/pkgs/by-name/xm/xmpp-bridge/package.nix
+++ b/pkgs/by-name/xm/xmpp-bridge/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
     mainProgram = "xmpp-bridge";
     maintainers = with lib.maintainers; [ gigahawk ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
