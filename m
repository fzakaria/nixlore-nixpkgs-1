From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/activation: document the arguments that are passed to the pre-switch-check script
Date: Tue, 28 Jan 2025 10:47:01 +0000
Message-ID: <377526.patch.713607abea89@nixpkgs.nixlore.dev>
In-Reply-To: <377526@nixpkgs.nixlore.dev>
References: <377526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377526/commits/713607abea89c61d29b2b621e14a1f08f2168df9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/pre-switch-check.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/activation/pre-switch-check.nix b/nixos/modules/system/activation/pre-switch-check.nix
index e8640a0db3f2..2b53e390b19d 100644
--- a/nixos/modules/system/activation/pre-switch-check.nix
+++ b/nixos/modules/system/activation/pre-switch-check.nix
@@ -44,6 +44,9 @@ in
       A set of shell script fragments that are executed before the switch to a
       new NixOS system configuration. A failure in any of these fragments will
       cause the switch to fail and exit early.
+      The scripts receive the new configuration path and the action verb passed
+      to switch-to-configuration, as the first and second positional arguments
+      (meaning that you can access them using `$1` and `$2`, respectively).
     '';
 
     type = lib.types.attrsOf lib.types.str;
