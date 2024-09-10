From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/freebsd: don't inherit curl from previous stage
Date: Tue, 10 Sep 2024 02:44:06 +0000
Message-ID: <340913.patch.5da4fa1dd683@nixpkgs.nixlore.dev>
In-Reply-To: <340913@nixpkgs.nixlore.dev>
References: <340913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340913/commits/5da4fa1dd6835e8d8c7dc398c5728b330dde415e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was adding dependencies on the bootstrap files for longer than
necessary.
---
 pkgs/stdenv/freebsd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 08768e0b9131..667905f264b0 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -485,7 +485,6 @@ in
       # we can import the foundational libs from boot-0
       # we can import bins and libs that DON'T get imported OR LINKED into the final stdenv from boot-0
       curl = prevStage.curlReal;
-      curlReal = super.curl;
       inherit (prevStage)
         fetchurl
         python3
@@ -511,7 +510,6 @@ in
     name = "freebsd";
     overrides = prevStage: self: super: {
       __bootstrapArchive = bootstrapArchive;
-      curl = prevStage.curlReal;
       fetchurl = prevStage.fetchurlReal;
       freebsd = super.freebsd.overrideScope (
         self': super': { localesPrev = prevStage.freebsd.localesReal; }
