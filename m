From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests/fscrypt: assert states
Date: Wed, 04 Jun 2025 20:19:43 +0000
Message-ID: <414045.patch.b214c60fb215@nixpkgs.nixlore.dev>
In-Reply-To: <414045@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045/commits/b214c60fb215e06775107d6993785dd69c101762
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fscrypt.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
index a5dc62622e30..2f65ba08ebb8 100644
--- a/nixos/tests/fscrypt.nix
+++ b/nixos/tests/fscrypt.nix
@@ -47,7 +47,8 @@
 
       with subtest("File should be readable again as alice"):
         login_as_alice()
-        machine.succeed("cat /home/alice/world")
+        assert "Unlocked: Yes" in machine.succeed("fscrypt status /home/alice")
+        assert "hello" in machine.succeed("cat /home/alice/world")
         logout()
     '';
 }
