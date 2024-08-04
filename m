From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.boot-stage1: fix gcc call when using clang
Date: Sun, 04 Aug 2024 02:10:38 +0000
Message-ID: <332139.patch.19c4e4bb351a@nixpkgs.nixlore.dev>
In-Reply-To: <332139@nixpkgs.nixlore.dev>
References: <332139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332139/commits/19c4e4bb351aec038deb7820c5c6160347fc65f1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot-stage1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index f07802b8c31e..738857e583a2 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -72,7 +72,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     boot.initrd.extraUtilsCommands = let
       compile = name: source: pkgs.runCommandCC name { inherit source; } ''
         mkdir -p "$out/bin"
-        echo "$source" | gcc -Wall -o "$out/bin/$name" -xc -
+        echo "$source" | $CC -Wall -o "$out/bin/$name" -xc -
       '';
 
       daemonize = name: source: compile name ''
