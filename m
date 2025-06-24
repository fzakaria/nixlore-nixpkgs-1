From: "Armin Mahdilou" <Armin.Mahdilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: add tpm2 device option
Date: Tue, 24 Jun 2025 21:53:14 +0000
Message-ID: <419703.patch.7e99418243c0@nixpkgs.nixlore.dev>
In-Reply-To: <419703@nixpkgs.nixlore.dev>
References: <419703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419703/commits/7e99418243c062249ad47f7acaf85cbe6c60ef24
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option will help to open luks device with TPM2.

Signed-off-by: Armin Mahdilou <Armin.Mahdilou@gmail.com>
---
 nixos/modules/system/boot/luksroot.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index af7362231ea5..a27976680e9b 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -601,6 +601,7 @@ let
               "no-write-workqueue"
             ]
             ++ optional (v.header != null) "header=${v.header}"
+            ++ optional (v.tpm2Device != null) "tpm2-device=${v.tpm2Device}"
             ++ optional (v.keyFileOffset != null) "keyfile-offset=${toString v.keyFileOffset}"
             ++ optional (v.keyFileSize != null) "keyfile-size=${toString v.keyFileSize}"
             ++ optional (v.keyFileTimeout != null) "keyfile-timeout=${builtins.toString v.keyFileTimeout}s"
@@ -821,6 +822,16 @@ in
                   '';
                 };
 
+                tpm2Device = mkOption {
+                  default = "auto";
+                  example = "/dev/tpmrm0";
+                  type = types.nullOr types.str;
+                  description = ''
+                    Takes either the special value "auto" or the path to a device node (e.g. /dev/tpmrm0) referring to a TPM2 security chip.
+                    null will remove the option from crypttab.
+                  '';
+                };
+
                 gpgCard = mkOption {
                   default = null;
                   description = ''
