From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/stalwart-mail: Fix tests for version 0.6
Date: Tue, 14 May 2024 08:00:06 +0000
Message-ID: <311592.patch.afc93001b300@nixpkgs.nixlore.dev>
In-Reply-To: <311592@nixpkgs.nixlore.dev>
References: <311592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311592/commits/afc93001b300cf030052ff29d9a8a9afaae4b825
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 1 +
 nixos/tests/stalwart-mail.nix                 | 8 ++++----
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 9cc919fd117d..3c413e49e118 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -39,6 +39,7 @@ in {
       storage.data = mkDefault "db";
       storage.fts = mkDefault "db";
       storage.blob = mkDefault "blob";
+      storage.lookup = mkDefault "db";
       resolver.type = mkDefault "system";
       resolver.public-suffix = mkDefault ["https://publicsuffix.org/list/public_suffix_list.dat"];
     };
diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
index 634c0e2e3926..2116797e751a 100644
--- a/nixos/tests/stalwart-mail.nix
+++ b/nixos/tests/stalwart-mail.nix
@@ -40,12 +40,12 @@ in import ./make-test-python.nix ({ lib, ... }: {
           };
         };
 
-        session.auth.mechanisms = [ "PLAIN" ];
-        session.auth.directory = "in-memory";
+        session.auth.mechanisms = [ [ "plain" ] ];
+        #session.auth.directory = "memory";
         storage.directory = "in-memory";  # shared with imap
 
-        session.rcpt.directory = "in-memory";
-        queue.outbound.next-hop = [ "local" ];
+        #session.rcpt.directory = "in-memory";
+        #queue.outbound.next-hop = [ "local" ];
 
         directory."in-memory" = {
           type = "memory";
