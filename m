From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] stdenv: pURL review suggestions - fix srcs flatten case
Date: Sun, 29 Jun 2025 21:54:50 +0000
Message-ID: <421125.patch.f7cbf2374b50@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/f7cbf2374b500cc2b87dbba11baa9b4ea03d6086
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 873d75d26d7b..e2464e76ac35 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -731,12 +731,14 @@ let
                 (attrs.src.meta.identifiers.purls or (
                   # some of the srcs may not have a PURL
                   filter (purl: purl != null) (
-                    map
-                      # get the PURLs from a single derivation
-                      (drv: drv.meta.identifiers.purls or null)
-
-                      # sometimes srcs is a single derivation
-                      (flatten (attrs.srcs or [ ]))
+                    flatten (
+                      map
+                        # get the PURLs from a single derivation
+                        (drv: drv.meta.identifiers.purls or null)
+
+                        # sometimes srcs is a single derivation
+                        (flatten (attrs.srcs or [ ]))
+                    )
                   )
                 )
                 )
