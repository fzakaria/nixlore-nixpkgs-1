From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: fix hasNoMaintainers for missing maintainers attr
Date: Wed, 20 Nov 2024 21:36:53 +0000
Message-ID: <357674.patch.e4945ac5bfc5@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674/commits/e4945ac5bfc5d98263ba478a589fadb9d384bf85
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when meta.maintainers wasn't defined, hasNoMaintainers would
return false, since it relied on its presence to check for its length.

Now, it returns true.
---
 pkgs/stdenv/generic/check-meta.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..de9c684205fe 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -96,8 +96,7 @@ let
 
   hasUnfreeLicense = attrs: hasLicense attrs && isUnfree attrs.meta.license;
 
-  hasNoMaintainers = attrs:
-    attrs ? meta.maintainers && (length attrs.meta.maintainers) == 0;
+  hasNoMaintainers = attrs: (attrs.meta.maintainers or [ ]) == [ ];
 
   isMarkedBroken = attrs: attrs.meta.broken or false;
 
