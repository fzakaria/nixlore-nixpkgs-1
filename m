From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/49] sshd: Disallow setting arbitrary capabilities on a file
Date: Tue, 15 Oct 2024 06:52:32 +0000
Message-ID: <348701.patch.9a736fb9f567@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/9a736fb9f5675a86a8dbc0289da0583fc3a0ee89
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
index 45cd5a710d27..b285890c891e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -857,6 +857,7 @@ in
               CapabilityBoundingSet = [
                 "~CAP_CHOWN"
                 "~CAP_FSETID"
+                "~CAP_SETFCAP"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
