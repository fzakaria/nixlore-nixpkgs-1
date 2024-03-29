From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: don't create list for single repository
Date: Fri, 29 Mar 2024 14:21:17 +0000
Message-ID: <300006.patch.7da4eda9befa@nixpkgs.nixlore.dev>
In-Reply-To: <300006@nixpkgs.nixlore.dev>
References: <300006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300006/commits/7da4eda9befaca382ca0af0a0d8541e2ed91110e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index eb4482be7894..8f83b7d242a7 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -455,21 +455,16 @@ let
       # of having it be undefined, but that wouldn't match the
       # other attributes.
       repository = let
-        getSrcs = attrs:
-          if attrs ? src
-          then
-            [ attrs.src ]
-          else
-            lib.filter (src: src ? meta.homepage) attrs.srcs;
+        getSrcs = attrs: lib.filter (src: src ? meta.homepage) attrs.srcs;
         getHomePages = srcs: map (src: src.meta.homepage) srcs;
         unlist = list:
           if lib.length list == 1
-          then
-            lib.elemAt list 0
-          else
-            list;
+          then lib.elemAt list 0
+          else list;
       in
-        unlist (getHomePages (getSrcs attrs));
+        if attrs ? src.meta.homepage
+        then attrs.src.meta.homepage
+        else unlist (getHomePages (getSrcs attrs));
     } // {
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
