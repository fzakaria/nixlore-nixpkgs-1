From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/postgresql: enforce passing the path as a string
Date: Thu, 11 Jul 2024 12:52:03 +0000
Message-ID: <326306.patch.c56832f8a7ab@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306/commits/c56832f8a7abda575ac6335202db6b5c36740390
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path type was used for its check but we don't actually want to allow path
literals here to begin with, so let's use str instead but keep the check.

Suggested-by: Maximilian Bosch <maximilian@mbosch.me>
---
 nixos/modules/services/databases/postgresql.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 5efc21e3bf1e..30542995a09e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -190,14 +190,18 @@ in
             };
 
             passwordFile = mkOption {
-              type = with lib.types; nullOr path;
-              apply = toString;
+              type = with lib.types; nullOr (str // {
+                # We don't want users to be able to pass a path literal here but
+                # it should look like a path.
+                check = it: lib.isString it && lib.types.path.check it;
+              });
               example = "/run/keys/db_user_pw";
               default = null;
               description = ''
                 The path to a file containing a password that is to be set as the user's PASSWORD field.
 
-                A path must be given because Nix strings would be exposed in Nix store through the .drv files.
+                A path must be given because Nix strings would be exposed in Nix store through the .drv files. You must
+                not pass a path literal either for the same reason. The path must therefore be represented as a string.
 
                 Note that the contents of this file are stripped of newlines and that surrounding whitespace is trimmed.
               '';
