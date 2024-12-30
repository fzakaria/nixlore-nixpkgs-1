From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pam_ldap: add update script
Date: Mon, 30 Dec 2024 01:31:43 +0000
Message-ID: <369276.patch.3548c24dce87@nixpkgs.nixlore.dev>
In-Reply-To: <369276@nixpkgs.nixlore.dev>
References: <369276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369276/commits/3548c24dce87d41aa423014b40914924385246ea
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pa/pam_ldap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pam_ldap/package.nix b/pkgs/by-name/pa/pam_ldap/package.nix
index 7da79331c360..78238155c7ae 100644
--- a/pkgs/by-name/pa/pam_ldap/package.nix
+++ b/pkgs/by-name/pa/pam_ldap/package.nix
@@ -5,6 +5,7 @@
   pam,
   openldap,
   perl,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     openldap
   ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://www.padl.com/OSS/pam_ldap.html";
     description = "LDAP backend for PAM";
