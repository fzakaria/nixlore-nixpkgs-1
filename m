From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] fetchFromGitHub: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:27 +0000
Message-ID: <300286.patch.c3dfb8e8fa54@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/c3dfb8e8fa542d8dde915f89f93def75b00b0ed2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetchgithub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 4ce3c6e84d76..eab1904e3dd6 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -19,6 +19,7 @@ let
   baseUrl = "https://${githubBase}/${owner}/${repo}";
   newMeta = meta // {
     homepage = meta.homepage or baseUrl;
+    repository = meta.repository or [ baseUrl ];
   } // lib.optionalAttrs (position != null) {
     # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
     position = "${position.file}:${toString position.line}";
