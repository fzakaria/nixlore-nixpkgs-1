From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/49] sshd: Disallow discretionary access control override
Date: Tue, 15 Oct 2024 06:52:33 +0000
Message-ID: <348701.patch.a29fc962b227@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/a29fc962b227880d8a351212548e1ae3b86f7dc5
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
index b285890c891e..a07edf0d8061 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -856,6 +856,7 @@ in
             {
               CapabilityBoundingSet = [
                 "~CAP_CHOWN"
+                "~CAP_DAC_OVERRIDE"
                 "~CAP_FSETID"
                 "~CAP_SETFCAP"
               ];
