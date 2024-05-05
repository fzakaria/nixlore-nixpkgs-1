From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanata: mark as broken on darwin
Date: Sun, 05 May 2024 00:32:04 +0000
Message-ID: <309149.patch.a73db800768c@nixpkgs.nixlore.dev>
In-Reply-To: <309149@nixpkgs.nixlore.dev>
References: <309149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309149/commits/a73db800768cc046d5e4fa4a0f955f6c5bb9943a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken on darwin since 1.6.0[1].

[1]: https://github.com/NixOS/nixpkgs/pull/306546
---
 pkgs/tools/system/kanata/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index efc0cdde46df..d5df91649898 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -37,5 +37,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ bmanuel linj ];
     platforms = platforms.unix;
     mainProgram = "kanata";
+    broken = stdenv.isDarwin;
   };
 }
