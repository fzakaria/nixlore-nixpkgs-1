From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/initrd: don't allow `emergencyAccess` to be null
Date: Fri, 16 Aug 2024 07:30:06 +0000
Message-ID: <335047.patch.fd68ae48a304@nixpkgs.nixlore.dev>
In-Reply-To: <335047@nixpkgs.nixlore.dev>
References: <335047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335047/commits/fd68ae48a3041762da89b0f3ae657bc6c4f03065
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't work previously, due to downstream code not expecting the
null case.

30c36b47062f5cab53da07d9ed4ff1bd2b98ce36 added the types from
`users.users.*.hashedPassword`, but probably `null` shouldn't have been
copied over - it doesn't make sense for `emergencyAccess` to deal with
the null case.

Users who want to set this to the value of one of their
`config.users.users.<user>.hashedPassword` options (still) need to check
for that to be `null`, and explicitly decide whether this means enabling
emergency access or not (or maybe using another fallback password?), but
that leaves this decision to the user.

This is cleaner than just assuming a desirable behaviour, and also means
we keep the types for emergencyAccess cleaner.

Closes #334337.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 0caea104b1b5..6e01df554666 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -224,7 +224,7 @@ in {
     };
 
     emergencyAccess = mkOption {
-      type = with types; oneOf [ bool (nullOr (passwdEntry str)) ];
+      type = with types; oneOf [ bool (passwdEntry str) ];
       description = ''
         Set to true for unauthenticated emergency access, and false for
         no emergency access.
