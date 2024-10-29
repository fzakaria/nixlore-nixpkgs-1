From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signing-party: Add missing Perl dep for caff
Date: Tue, 29 Oct 2024 14:45:20 +0000
Message-ID: <352125.patch.3204c98b9540@nixpkgs.nixlore.dev>
In-Reply-To: <352125@nixpkgs.nixlore.dev>
References: <352125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352125/commits/3204c98b95405135953da4d44c5a77934405c667
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 352117
---
 pkgs/tools/security/signing-party/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/signing-party/default.nix b/pkgs/tools/security/signing-party/default.nix
index d0c50ddad087..5780fca0250e 100644
--- a/pkgs/tools/security/signing-party/default.nix
+++ b/pkgs/tools/security/signing-party/default.nix
@@ -124,7 +124,7 @@ in stdenv.mkDerivation rec {
 
     wrapProgram $out/bin/caff --set PERL5LIB \
       ${with perlPackages; makePerlPath ([
-        TextTemplate MIMETools MailTools TimeDate NetIDNEncode ]
+        TextTemplate MIMETools MailTools TimeDate NetIDNEncode SubHandlesVia ]
         ++ GnuPGInterfaceRuntimeDependencies)} \
       --prefix PATH ":" \
       "${lib.makeBinPath [ nettools gnupg ]}"
