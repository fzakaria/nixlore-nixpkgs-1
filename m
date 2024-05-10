From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modules: remove a few whitespaces from the pw override parts
Date: Fri, 10 May 2024 02:22:07 +0000
Message-ID: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
In-Reply-To: <310484@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484/commits/cb9b3fd78877f2bb984d92d7ee50fe5fbb479e44
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the evaluation warnings have a two or even three lines of
whitespace between paragraphs.
---
 nixos/modules/config/users-groups.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index d225da551663..38d40e99abd6 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -53,13 +53,9 @@ let
         "*"    # password unset
       ]);
 
-  overrideOrderMutable = ''
-    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`
-  '';
+  overrideOrderMutable = ''{option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`'';
 
-  overrideOrderImmutable = ''
-    {option}`initialHashedPassword` -> {option}`hashedPassword` -> {option}`initialPassword` -> {option}`password` -> {option}`hashedPasswordFile`
-  '';
+  overrideOrderImmutable = ''{option}`initialHashedPassword` -> {option}`hashedPassword` -> {option}`initialPassword` -> {option}`password` -> {option}`hashedPasswordFile`'';
 
   overrideOrderText = isMutable: ''
     If the option {option}`users.mutableUsers` is
@@ -1002,9 +998,7 @@ in {
         & `hashedPasswordFile` set to a non-null value.
 
         ${multiplePasswordsWarning}
-
         ${overrideOrderText cfg.mutableUsers}
-
         The values of these options are:
         ${concatMapStringsSep
           "\n"
