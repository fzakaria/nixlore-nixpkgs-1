From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: inherit meta from src.meta
Date: Fri, 30 Aug 2024 09:45:57 +0000
Message-ID: <338366.patch.2bcfeccb1aed@nixpkgs.nixlore.dev>
In-Reply-To: <338366@nixpkgs.nixlore.dev>
References: <338366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338366/commits/2bcfeccb1aedb63cbd039ecf645cdebc30fd66fc
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This opens the road to removing a lot of the repetition we see in the
meta attributes. Most of the time, computed values such as the changelog
URL are already known from the source fetcher.
---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..27db9c42ddc3 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -481,6 +481,7 @@ let
         ]
         ++ optional (hasOutput "man") "man";
     }
+    // attrs.src.meta or { }
     // attrs.meta or { }
     # Fill `meta.position` to identify the source location of the package.
     // optionalAttrs (pos != null) {
