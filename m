From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: mark as broken
Date: Mon, 12 Aug 2024 10:51:35 +0000
Message-ID: <334108.patch.85554417fa25@nixpkgs.nixlore.dev>
In-Reply-To: <334108@nixpkgs.nixlore.dev>
References: <334108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334108/commits/85554417fa25e5380c7e1fbce663e791fdda02e6
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index d74f706cbf92..f2e7775d775d 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -157,5 +157,7 @@ python3.pkgs.buildPythonApplication {
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = with maintainers; [ bbjubjub ];
+    # test "test_reestablish_with_old_state" hangs indefinitely, 2 other tests fail
+    broken = true;
   };
 }
