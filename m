From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.misc: don't build docs
Date: Tue, 25 Mar 2025 16:35:32 +0000
Message-ID: <393128.patch.b140839dd255@nixpkgs.nixlore.dev>
In-Reply-To: <393128@nixpkgs.nixlore.dev>
References: <393128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393128/commits/b140839dd25520a907f1b002e1a9c3cdc529dacc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're not used, saves a statistically insignificant amount of Hydra time.
---
 nixos/tests/misc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 5734b900f152..55d719aeafbb 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -19,7 +19,6 @@ import ./make-test-python.nix (
           }
         ];
         environment.variables.EDITOR = lib.mkOverride 0 "emacs";
-        documentation.nixos.enable = lib.mkOverride 0 true;
         systemd.tmpfiles.rules = [ "d /tmp 1777 root root 10d" ];
         systemd.tmpfiles.settings."10-test"."/tmp/somefile".d = { };
         virtualisation.fileSystems = {
