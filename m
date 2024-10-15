From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/49] sshd: Disallow bypassing file/directory read/execute permission checks
Date: Tue, 15 Oct 2024 06:52:34 +0000
Message-ID: <348701.patch.f80e73473d44@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/f80e73473d44f7535e6343a892d38c201402ab1b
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
index a07edf0d8061..0063f4042e38 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -857,6 +857,7 @@ in
               CapabilityBoundingSet = [
                 "~CAP_CHOWN"
                 "~CAP_DAC_OVERRIDE"
+                "~CAP_DAC_READ_SEARCH"
                 "~CAP_FSETID"
                 "~CAP_SETFCAP"
               ];
