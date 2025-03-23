From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql: fix build
Date: Sun, 23 Mar 2025 17:55:53 +0000
Message-ID: <392464.patch.7ac19dea7d65@nixpkgs.nixlore.dev>
In-Reply-To: <392464@nixpkgs.nixlore.dev>
References: <392464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392464/commits/7ac19dea7d65ff8709c976455cd2d51c6fed3dca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent tzdata update to 2025a broke postgres' test suite. Until the
next minor releases come out, we'll apply upstream's commit to fix this
as a patch.

(cherry picked from commit 0238f9cf84e38af0ba9e6d6c5d7dee7f6088c559)
---
 pkgs/servers/sql/postgresql/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 686be6123a67..26e19f6e2b8c 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -237,6 +237,11 @@ let
           ./patches/paths-for-split-outputs.patch
           ./patches/paths-with-postgresql-suffix.patch
 
+          (fetchpatch {
+            url = "https://github.com/postgres/postgres/commit/8108674f0e5639baebcf03b54b7ccf9e9a8662a2.patch";
+            hash = "sha256-EQJkDR0eb7QWCjyMzXMn+Vbcwx3MMdC83oN7XSVJP0U=";
+          })
+
           (substituteAll {
             src = ./patches/locale-binary-path.patch;
             locale = "${
