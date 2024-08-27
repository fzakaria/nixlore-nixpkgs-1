From: "nora" <48135649+Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: Don't use rounds for ed25519 in example
Date: Tue, 27 Aug 2024 12:27:06 +0000
Message-ID: <337698.patch.07d609e1e260@nixpkgs.nixlore.dev>
In-Reply-To: <337698@nixpkgs.nixlore.dev>
References: <337698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337698/commits/07d609e1e260b72c32cdf9f01be83aef5e859261
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ed25519 has no configuration parameters, -a is ignored by ssh-keygen for it.
---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 1e4e34a4f167..a378727f9abf 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -269,7 +269,7 @@ in
           ];
         example =
           [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; rounds = 100; openSSHFormat = true; }
-            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; rounds = 100; comment = "key comment"; }
+            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; comment = "key comment"; }
           ];
         description = ''
           NixOS can automatically generate SSH host keys.  This option
