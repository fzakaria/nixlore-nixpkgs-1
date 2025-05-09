From: "Sumit Kumar" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildImage: accept meta attribute
Date: Fri, 09 May 2025 09:28:42 +0000
Message-ID: <405516.patch.557a2cd7a672@nixpkgs.nixlore.dev>
In-Reply-To: <405516@nixpkgs.nixlore.dev>
References: <405516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405516/commits/557a2cd7a6724de5ca416a467a586c4056e73683
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for the standard meta attribute to dockerTools.buildImage,
allowing users to attach description, position, and other metadata to Docker
image derivations without needing to use overrideAttrs.

Fixes #335877

formatting
---
 pkgs/build-support/docker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ca3692029181..79037a1b74e8 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -640,6 +640,8 @@ rec {
       includeNixDB ? false,
       # Deprecated.
       contents ? null,
+      # Metadata about the image.
+      meta ? { },
     }:
 
     let
