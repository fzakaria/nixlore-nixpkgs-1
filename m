From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/stratis: fix test
Date: Thu, 13 Mar 2025 02:15:25 +0000
Message-ID: <389415.patch.475dd3fe95fe@nixpkgs.nixlore.dev>
In-Reply-To: <389415@nixpkgs.nixlore.dev>
References: <389415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389415/commits/475dd3fe95fe54aa790ebfc7c9beff49626c3dea
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/stratis/encryption.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/stratis/encryption.nix b/nixos/tests/stratis/encryption.nix
index 719d8dd25841..583c881ecaac 100644
--- a/nixos/tests/stratis/encryption.nix
+++ b/nixos/tests/stratis/encryption.nix
@@ -30,7 +30,7 @@ import ../make-test-python.nix (
         machine.succeed("stratis pool rebind keyring  testpool testkey2")
         # test restarting encrypted pool
         machine.succeed("stratis pool stop  --name testpool")
-        machine.succeed("stratis pool start --name testpool --unlock-method keyring")
+        machine.succeed("stratis pool start --name testpool --unlock-method any")
       '';
   }
 )
