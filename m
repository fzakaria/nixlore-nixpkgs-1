From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/49] sshd: Disallow changing owner of files
Date: Tue, 15 Oct 2024 06:52:30 +0000
Message-ID: <348701.patch.cb96a48dc7fd@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/cb96a48dc7fdfd27f9e2d2f16cce2a36bb616b97
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by `systemd-analyze security sshd`.

See `man 7 capabilities` for details.
---
 nixos/modules/services/networking/ssh/sshd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 21e02ebf0423..2a6a42e727e6 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -854,6 +854,9 @@ in
 
           serviceConfig =
             {
+              CapabilityBoundingSet = [
+                "~CAP_CHOWN"
+              ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
                 + "${cfg.package}/bin/sshd "
