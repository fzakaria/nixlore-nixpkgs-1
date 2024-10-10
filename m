From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jfrog-cli: set proxyVendor due to case sensitivity issues
Date: Thu, 10 Oct 2024 14:30:13 +0000
Message-ID: <347746.patch.25bea19c7130@nixpkgs.nixlore.dev>
In-Reply-To: <347746@nixpkgs.nixlore.dev>
References: <347746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347746/commits/25bea19c7130240c2ce607238c0fb92360c5179c
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonas Köhnen <mail@satoqz.net>
---
 pkgs/tools/misc/jfrog-cli/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
index 39a3e0ad8582..e3b06b2f76e4 100644
--- a/pkgs/tools/misc/jfrog-cli/default.nix
+++ b/pkgs/tools/misc/jfrog-cli/default.nix
@@ -16,7 +16,8 @@ buildGo123Module rec {
     hash = "sha256-ddwGmXb616kDNNNTNUykiEWX/2ihUpgetZ/va943RiQ=";
   };
 
-  vendorHash = "sha256-CT+flwvPC9IRWBMyCHtj25F/szeeno9OHMs3+D0J58g=";
+  proxyVendor = true;
+  vendorHash = "sha256-1xUCQF2UDHAmzibixv9pR6G2gvXxIStCyBuz608UpIQ=";
 
   postPatch = ''
     # Patch out broken test cleanup.
