From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers-list.nix: allow maintainer contact using Discourse
Date: Sun, 17 Dec 2023 20:09:07 +0000
Message-ID: <275059.patch.58c3b724be6a@nixpkgs.nixlore.dev>
In-Reply-To: <275059@nixpkgs.nixlore.dev>
References: <275059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275059/commits/58c3b724be6aa76e5cd0d503eb59196a0dc7a846
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix       | 6 +++---
 maintainers/maintainer-list.nix | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index be1c8aaa85c5..c3cfa7734d32 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -29,10 +29,10 @@ let
         id=$(jq -r '.id' <<< "$info")
         echo "The GitHub ID for GitHub user ${checkedAttrs.github} is $id:"
         echo -e "    githubId = $id;\n"
-      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''
-        echo ${lib.escapeShellArg (lib.showOption prefix)}': At least one of `email`, `github` or `matrix` must be specified, so that users know how to reach you.'
+      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null && checkedAttrs.discourse == null) ''
+        echo ${lib.escapeShellArg (lib.showOption prefix)}': At least one of `email`, `discourse`, `github` or `matrix` must be specified, so that users know how to reach you.'
       '' ++ lib.optional (checkedAttrs.email != null && lib.hasSuffix "noreply.github.com" checkedAttrs.email) ''
-        echo ${lib.escapeShellArg (lib.showOption prefix)}': If an email address is given, it should allow people to reach you. If you do not want that, you can just provide `github` or `matrix` instead.'
+        echo ${lib.escapeShellArg (lib.showOption prefix)}': If an email address is given, it should allow people to reach you. If you do not want that, you can just provide `discourse`, `github` or `matrix` instead.'
       '';
     in lib.deepSeq checkedAttrs checks;
 
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aa09b1fe5e45..41bab69d8a12 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4,9 +4,10 @@
       # Required
       name = "Your name";
 
-      # Optional, but at least one of email, matrix or githubId must be given
+      # Optional, but at least one of email, matrix, discourse or githubId must be given
       email = "address@example.org";
       matrix = "@user:example.org";
+      discourse = "DiscourseHandle";
       github = "GithubUsername";
       githubId = your-github-id;
 
@@ -22,6 +23,7 @@
     - `name` is a name that people would know and recognize you by,
     - `email` is your maintainer email address,
     - `matrix` is your Matrix user ID,
+    - `discourse` is your handle on https://discourse.nixos.org/
     - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
     - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
     - `keys` is a list of your PGP/GPG key fingerprints.
