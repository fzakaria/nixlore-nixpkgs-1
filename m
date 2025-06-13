From: "Jessie Ross" <j@scjr.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] command-not-found: Add more context to error msg
Date: Fri, 13 Jun 2025 11:23:57 +0000
Message-ID: <416425.patch.0e144f8f2723@nixpkgs.nixlore.dev>
In-Reply-To: <416425@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425/commits/0e144f8f2723dccaa646d256a018ab8d8515f39b
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/command-not-found/command-not-found.pl  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 4a6b7fa22381..64f0f1a49877 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -14,8 +14,9 @@ if (! -e $dbPath) {
     print STDERR "$program: command not found\n";
     print STDERR "\n";
     print STDERR "command-not-found: Missing package database\n";
-    print STDERR "This likely means the database hasn't been generated yet.\n";
-    print STDERR "This tool requires nix-channels to generate the database.\n";
+    print STDERR "command-not-found is a tool for searching for missing packages.\n";
+    print STDERR "No database was found, this likely means the database hasn't been generated yet.\n";
+    print STDERR "This tool requires nix-channels to generate the database for the `nixos` channel.\n";
     print STDERR "\n";
     print STDERR "If you are using nix-channels you can run:\n";
     print STDERR "    sudo nix-channels --update\n";
