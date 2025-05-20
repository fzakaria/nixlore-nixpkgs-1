From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Pass rewriteURL to freebsd and native stdenvs
Date: Tue, 20 May 2025 09:32:20 +0000
Message-ID: <409010.patch.c0004e66783e@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010/commits/c0004e66783e3f239dcc3965f5ca1a7d719ceddf
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was missing from abda866f172173b6fd16ccec9b15fb1cbb649cb2

While the native stdenv's eval seems to be broken anyways,
the freebsd one at least evaluates again with this
---
 pkgs/stdenv/native/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 2be03abd9528..7059d66322d5 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -192,6 +192,7 @@ in
         inherit lib stdenvNoCC;
         # Curl should be in /usr/bin or so.
         curl = null;
+        inherit (config) rewriteURL;
       };
 
     }
