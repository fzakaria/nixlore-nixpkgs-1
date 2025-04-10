From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: update documentation patch
Date: Thu, 10 Apr 2025 07:16:27 +0000
Message-ID: <397603.patch.b932e6aa3408@nixpkgs.nixlore.dev>
In-Reply-To: <397603@nixpkgs.nixlore.dev>
References: <397603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397603/commits/b932e6aa3408731bb799f414cfc01f655f02db40
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git/git-send-email-honor-PATH.patch       | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch b/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
index ef384a98e0c8..04c02fb853ea 100644
--- a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
+++ b/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
@@ -1,8 +1,17 @@
-diff --git a/Documentation/git-send-email.txt b/Documentation/git-send-email.txt
-index 3db4eab4ba..39bc0e77c9 100644
+diff --git a/Documentation/git-send-email.adoc b/Documentation/git-send-email.adoc
+index 7f223db42d..7e46a07d31 100644
 --- a/Documentation/git-send-email.adoc
 +++ b/Documentation/git-send-email.adoc
-@@ -220,9 +220,9 @@ a password is obtained using 'git-credential'.
+@@ -177,7 +177,7 @@ Sending
+ 	The command will be executed in the shell if necessary.  Default
+ 	is the value of `sendemail.sendmailCmd`.  If unspecified, and if
+ 	--smtp-server is also unspecified, git-send-email will search
+-	for `sendmail` in `/usr/sbin`, `/usr/lib` and $PATH.
++	for `sendmail` in $PATH.
+ 
+ --smtp-encryption=<encryption>::
+ 	Specify in what way encrypting begins for the SMTP connection.
+@@ -233,9 +233,9 @@ a password is obtained using 'git-credential'.
  --smtp-server=<host>::
  	If set, specifies the outgoing SMTP server to use (e.g.
  	`smtp.example.com` or a raw IP address).  If unspecified, and if
@@ -16,10 +25,10 @@ index 3db4eab4ba..39bc0e77c9 100644
  For backward compatibility, this option can also specify a full pathname
  of a sendmail-like program instead; the program must support the `-i`
 diff --git a/git-send-email.perl b/git-send-email.perl
-index e65d969d0b..508d49483d 100755
+index 798d59b84f..69c9cc2a7d 100755
 --- a/git-send-email.perl
 +++ b/git-send-email.perl
-@@ -1066,8 +1066,7 @@ sub expand_one_alias {
+@@ -1091,8 +1091,7 @@ sub expand_one_alias {
  }
  
  if (!defined $sendmail_cmd && !defined $smtp_server) {
