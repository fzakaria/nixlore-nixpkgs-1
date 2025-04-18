From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isync: stop using `with lib;`; fix meta.changelog
Date: Fri, 18 Apr 2025 16:41:54 +0000
Message-ID: <399791.patch.4cbe8cbd500e@nixpkgs.nixlore.dev>
In-Reply-To: <399791@nixpkgs.nixlore.dev>
References: <399791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399791/commits/4cbe8cbd500ebef0a174a3df295bb34f3734e8c2
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog url was trying to link to a nonexistent release for
`lib.version`.
---
 pkgs/tools/networking/isync/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index b3a9df02831f..017e6dd96ada 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -60,19 +60,19 @@ stdenv.mkDerivation (finalAttrs: {
         }"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://isync.sourceforge.net/";
     # https://sourceforge.net/projects/isync/
-    changelog = "https://sourceforge.net/p/isync/isync/ci/v${version}/tree/NEWS";
+    changelog = "https://sourceforge.net/p/isync/isync/ci/v${finalAttrs.version}/tree/NEWS";
     description = "Free IMAP and MailDir mailbox synchronizer";
     longDescription = ''
       mbsync (formerly isync) is a command line application which synchronizes
       mailboxes. Currently Maildir and IMAP4 mailboxes are supported. New
       messages, message deletions and flag changes can be propagated both ways.
     '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ primeos ];
     mainProgram = "mbsync";
   };
 })
