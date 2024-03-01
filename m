From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] forgejo: 1.20.6-1 -> 1.20.6-1-unstable-2024-02-22
Date: Fri, 01 Mar 2024 19:24:43 +0000
Message-ID: <292640.patch.e1c388587aab@nixpkgs.nixlore.dev>
In-Reply-To: <292640@nixpkgs.nixlore.dev>
References: <292640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292640/commits/e1c388587aabd2fade58c54ebfb243aec3a7fb28
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the version string looks silly, but it's just how our version
guidelines for such cases intend it.

This is 1.20.6-1 with the XSS security fix backported from 1.21.6-0,
after some amazing help from the Forgejo maintainers in
#forgejo-development:matrix.org.

Thanks a lot again!

https://codeberg.org/forgejo/forgejo/pulls/2443

https://forgejo.org/2024-02-release-v1-21-6-0/#cross-site-scripting-xss-vulnerability
---
 pkgs/applications/version-management/forgejo/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 9403a091078b..02f348c2b6c4 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -39,13 +39,17 @@ let
 in
 buildGoModule rec {
   pname = "forgejo";
-  version = "1.20.6-1";
+  version = "1.20.6-1-unstable-2024-02-22";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "forgejo";
     repo = "forgejo";
-    rev = "v${version}";
+    # latest commit from 1.20.x branch (2024-02-22) with 1.21.6-0's XSS fix backported.
+    # coordinated with upstream in #forgejo-development:matrix.org :)
+    # https://codeberg.org/forgejo/forgejo/pulls/2443
+    # https://codeberg.org/forgejo/forgejo/commit/2fe5f6f73283c2f6935ded62440a1f15ded12dcd
+    rev = "2fe5f6f73283c2f6935ded62440a1f15ded12dcd";
     hash = "sha256-s+hYFpgQ6MJgQBRW3Ze7BIjvsc765D5sAcrtO/wmIgo=";
   };
 
