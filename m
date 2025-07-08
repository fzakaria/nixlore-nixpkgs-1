From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/sources: add jj to clean source
Date: Tue, 08 Jul 2025 21:02:21 +0000
Message-ID: <423613.patch.ff4b407e3cf8@nixpkgs.nixlore.dev>
In-Reply-To: <423613@nixpkgs.nixlore.dev>
References: <423613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423613/commits/ff4b407e3cf81dd440b9fe946681609dff24cb50
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 47376d0d0369..5dff2651d354 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -42,7 +42,9 @@ let
       # Filter out version control software files/directories
       (
         baseName == ".git"
-        || type == "directory" && (baseName == ".svn" || baseName == "CVS" || baseName == ".hg")
+        ||
+          type == "directory"
+          && (baseName == ".svn" || baseName == "CVS" || baseName == ".hg" || baseName == ".jj")
       )
       ||
         # Filter out editor backup / swap files.
