From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/dovecot: Make quoted-strings regexp compatible with macOS (cf: https://github.com/NixOS/nix/issues/1537)
Date: Sun, 04 Feb 2024 00:13:48 +0000
Message-ID: <286184.patch.37681fe358ab@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184/commits/37681fe358abb5933a715dc515d5f5a0cbb29137
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also avoid trimming single-line string values unnecessarily.
---
 nixos/modules/services/mail/dovecot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 546361a17e01..f1bb40b5b74f 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -32,7 +32,7 @@ let
         # Find index of last non-empty line in line list
         lastContentIndex = length lines - (findFirstIndex (
           line: match "[[:space:]]*" line == null  # <=> Line is not empty
-        ) (length lines) (reverseList lines));
+        ) (length lines - 1) (reverseList lines));
         # Drop empty trailing lines from line list
         trimmedLines = sublist 0 lastContentIndex lines;
       in
@@ -47,7 +47,7 @@ let
   escapeDovecotString = string:
     let
       escapedString = escape ["\\" "\""] string;
-    in   if match ''[[:space:]]*<.*|.*[[:space:]#"\].*|'' string != null
+    in   if match ''[[:space:]]*<.*|.*[[:space:]#"\\].*|^$'' string != null
     then "\"${formatDovecotMultiline escapedString}\""
     else string;
 
