From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open62541: fix tests
Date: Mon, 19 May 2025 17:47:34 +0000
Message-ID: <408809.patch.61540a8c662f@nixpkgs.nixlore.dev>
In-Reply-To: <408809@nixpkgs.nixlore.dev>
References: <408809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408809/commits/61540a8c662f0b9e31b46bef546b52d00869bc9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c451a5ea2418f452b729187db835ac4656aa4405)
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
