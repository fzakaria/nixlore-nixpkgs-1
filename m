From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] aws-lc: ensure pregenerated sources don't leak
Date: Sat, 12 Dec 2026 15:19:37 +0000
Message-ID: <601400.patch.d1b5fc1ed76e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d1b5fc1ed76e88de37297723e74cafad4d18106a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151937.u_Qi0QFtNYToDMWDrWEOuTdGUD4bollowm1S35nCijs@z>

this should be covered by including go and perl in build inputs, but it
makes us feel better and more confident we won't accidentally regress if
we just get rid of the files completely before cmake ever gets to see
them.
---
 pkgs/by-name/aw/aws-lc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 3f5e0bde1a17..dc75ed3cdb94 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   # it seems that ENABLE_DIST_PKG rejects apple because of symbol versioning,
   # but we disable symbol versioning ourselves.
   postPatch = ''
+    rm -r generated-src
+
     substituteInPlace CMakeLists.txt \
       --replace-fail "if(NOT UNIX OR APPLE)" "if(NOT UNIX)"
   '';
