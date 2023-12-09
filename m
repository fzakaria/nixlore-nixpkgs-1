From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sat, 09 Dec 2023 23:19:16 +0000
Message-ID: <273220.patch.6498631cd995@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220/commits/6498631cd995a864362434713f863c5caea51f62
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs development takes place on 3 platforms:

- GitHub: github.com
- Discourse: discourse.nixos.org
- Matrix: nixos.org server.

As neither Discourse or Matrix are code-oriented platform, we usually expect _at least_
that maintainers are present over GitHub so we can mention them, interact with them via
GitHub automation.

In the future, we may revisit this and remove this restriction if we have
an equivalent silo of data containing information about our own users which we can consume.

In the time being, GitHub remains the only platform against where we can build identity
authentication in the project.
---
 maintainers/maintainer-list.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b22356e713c7..c7b39a1ff900 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3,12 +3,12 @@
     handle = {
       # Required
       name = "Your name";
+      github = "GithubUsername";
+      githubId = your-github-id;
 
-      # Optional, but at least one of email, matrix or githubId must be given
+      # Optional
       email = "address@example.org";
       matrix = "@user:example.org";
-      github = "GithubUsername";
-      githubId = your-github-id;
 
       keys = [{
         fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
