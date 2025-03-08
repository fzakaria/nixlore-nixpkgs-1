From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .editorconfig: unify free-standing bash with Nix-embedded bash
Date: Sat, 08 Mar 2025 00:29:32 +0000
Message-ID: <388089.patch.fe280c1a67e5@nixpkgs.nixlore.dev>
In-Reply-To: <388089@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089/commits/fe280c1a67e5c8edf6bb978ad70fc007a39d7922
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We believe these two should look the same.

Co-authored-by: Connor Baker <connorbaker01@gmail.com>
---
 .editorconfig | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index ce32c88d7c90..77b1889a8da0 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -35,8 +35,12 @@ indent_size = 1
 [*.{json,lock,md,nix,rb}]
 indent_size = 2
 
-# Match perl/python/shell scripts, set indent width of four
-[*.{bash,pl,pm,py,sh}]
+# Match all the Bash code in Nix files, set indent width of two
+[*.{bash,sh}]
+indent_size = 2
+
+# Match Perl and Python scripts, set indent width of four
+[*.{pl,pm,py}]
 indent_size = 4
 
 # Match gemfiles, set indent to spaces with width of two
