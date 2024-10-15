From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/49] sshd: Disallow blocking system suspension
Date: Tue, 15 Oct 2024 06:52:40 +0000
Message-ID: <348701.patch.1ef05435c9ca@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/1ef05435c9ca4b866357b0007ef1d66241b00c21
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 7 capabilities` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 44aadabab58a..940f04cf9e08 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -858,6 +858,7 @@ in
                 "~CAP_AUDIT_CONTROL"
                 "~CAP_AUDIT_READ"
                 "~CAP_AUDIT_WRITE"
+                "~CAP_BLOCK_SUSPEND"
                 "~CAP_CHOWN"
                 "~CAP_DAC_OVERRIDE"
                 "~CAP_DAC_READ_SEARCH"
