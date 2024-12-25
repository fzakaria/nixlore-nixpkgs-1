From: "Julie B." <no-reply@bbjubjub.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: unbreak
Date: Wed, 25 Dec 2024 15:43:56 +0000
Message-ID: <368149.patch.a689ece741d2@nixpkgs.nixlore.dev>
In-Reply-To: <368149@nixpkgs.nixlore.dev>
References: <368149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368149/commits/a689ece741d27c8d00cfac5de4b917a12c7d7357
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index e2d1f54c63a9..8e2ad76b2655 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -109,6 +109,9 @@ python3.pkgs.buildPythonApplication {
     # copy the patched `/run_electrum` over `/electrum/electrum`
     # so the aiorpcx compatibility patch is used
     cp run_electrum electrum_ltc/electrum-ltc
+
+    # refresh stale generated code, per electrum_ltc/paymentrequest.py line 40
+    protoc --proto_path=electrum_ltc/ --python_out=electrum_ltc/ electrum_ltc/paymentrequest.proto
   '';
 
   preBuild =
