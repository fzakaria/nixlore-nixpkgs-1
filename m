From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] tests/taler: update exchange node config
Date: Mon, 02 Jun 2025 07:39:16 +0000
Message-ID: <413157.patch.cc6b7a0ccde3@nixpkgs.nixlore.dev>
In-Reply-To: <413157@nixpkgs.nixlore.dev>
References: <413157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413157/commits/cc6b7a0ccde38f24dd5e9f6b394458969a3385ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3213654cf8a9de0d32bf54823d30050b80ccdd80)
---
 nixos/tests/taler/common/nodes.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/taler/common/nodes.nix b/nixos/tests/taler/common/nodes.nix
index 2b9a9ea6a878..7da90ea528cb 100644
--- a/nixos/tests/taler/common/nodes.nix
+++ b/nixos/tests/taler/common/nodes.nix
@@ -65,9 +65,12 @@ rec {
               enable = true;
               debug = true;
               openFirewall = true;
+              # https://docs.taler.net/taler-exchange-manual.html#coins-denomination-keys
+              # NOTE: use `taler-harness`, not `taler-wallet-cli`
               denominationConfig = lib.readFile ../conf/taler-denominations.conf;
               settings = {
                 exchange = {
+                  inherit CURRENCY;
                   MASTER_PUBLIC_KEY = "2TQSTPFZBC2MC4E52NHPA050YXYG02VC3AB50QESM6JX1QJEYVQ0";
                   BASE_URL = "http://exchange:8081/";
                 };
