From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.freetube: mark as broken on aarch64-linux
Date: Sat, 03 Feb 2024 21:57:28 +0000
Message-ID: <286160.patch.6514ed0d9a91@nixpkgs.nixlore.dev>
In-Reply-To: <286160@nixpkgs.nixlore.dev>
References: <286160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286160/commits/6514ed0d9a919321b2edbe71ba45df0007f87311
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freetube.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index f285384b68e0..faa534938227 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -23,6 +23,8 @@ let
       inherit name;
       nodes = { "${name}" = machine; };
       meta.maintainers = with pkgs.lib.maintainers; [ kirillrdy ];
+      # time-out on ofborg
+      meta.broken = pkgs.stdenv.isAarch64;
       enableOCR = true;
 
       testScript = ''
