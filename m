From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mattermost: build without long test suite by default
Date: Sun, 26 Jan 2025 00:33:08 +0000
Message-ID: <376838.patch.7e1b06860eee@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838/commits/7e1b06860eeea6d48ec49b370cb836f49a6a4d33
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was good for the unstable cycle to sort things out, switch it for
25.05 release since it's still in the passthru.
---
 pkgs/by-name/ma/mattermost/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index d6624fde408d..5ab3025bf425 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -80,7 +80,7 @@ let
           tests.mattermostWithTests = withTests;
         };
     in
-    finalPassthru.withTests;
+    finalPassthru.withoutTests;
 in
 buildMattermost rec {
   pname = "mattermost";
