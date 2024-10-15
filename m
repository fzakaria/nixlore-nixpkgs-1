From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/49] sshd: Disallow changing set-user-ID and set-group-ID bits of files
Date: Tue, 15 Oct 2024 06:52:31 +0000
Message-ID: <348701.patch.b28f2059bbe7@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/b28f2059bbe7c2f2b21dff7e334495c8f4445cfd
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
index 2a6a42e727e6..45cd5a710d27 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -856,6 +856,7 @@ in
             {
               CapabilityBoundingSet = [
                 "~CAP_CHOWN"
+                "~CAP_FSETID"
               ];
               ExecStart =
                 (lib.optionalString cfg.startWhenNeeded "-")
