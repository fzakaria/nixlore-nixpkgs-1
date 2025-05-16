From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open62541: fix tests
Date: Fri, 16 May 2025 17:02:27 +0000
Message-ID: <407676.patch.c451a5ea2418@nixpkgs.nixlore.dev>
In-Reply-To: <407676@nixpkgs.nixlore.dev>
References: <407676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407676/commits/c451a5ea2418f452b729187db835ac4656aa4405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open62541/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index dfa3b403c633..c64f9bbd10f6 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -150,6 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
       rm -r bin/libopen62541*
     '';
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   passthru.tests =
