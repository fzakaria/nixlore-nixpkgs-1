From: "Topi" <17724308+prTopi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.freetube: mark as broken on aarch64-linux
Date: Sun, 21 Jan 2024 14:12:06 +0000
Message-ID: <282597.patch.c2cbe752d35e@nixpkgs.nixlore.dev>
In-Reply-To: <282597@nixpkgs.nixlore.dev>
References: <282597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282597/commits/c2cbe752d35e7989c626392480341d9051323363
X-GitHub-Login: prTopi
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
