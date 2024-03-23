From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor-suite: mark as broken
Date: Sat, 23 Mar 2024 11:34:12 +0000
Message-ID: <298334.patch.c3520251de8a@nixpkgs.nixlore.dev>
In-Reply-To: <298334@nixpkgs.nixlore.dev>
References: <298334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298334/commits/c3520251de8aeac0a69b61e21a17606a140e2684
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/trezor-suite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
index 13b29dbc200f..a00d732590ee 100644
--- a/pkgs/applications/blockchains/trezor-suite/default.nix
+++ b/pkgs/applications/blockchains/trezor-suite/default.nix
@@ -60,5 +60,7 @@ appimageTools.wrapType2 rec {
     maintainers = with maintainers; [ prusnak ];
     platforms = [ "aarch64-linux" "x86_64-linux" ];
     mainProgram = "trezor-suite";
+    # apparently there is some issue that prevents Trezor Suite from seeing the device on NixOS
+    broken = stdenv.isLinux;
   };
 }
