From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] Revert "rebar3: don't patchShebangs"
Date: Tue, 15 Jul 2025 10:58:54 +0000
Message-ID: <425387.patch.cab9f2c66e68@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/cab9f2c66e684701a099c166174e9a07758e1147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 41d70b192f32f4740287a081711a4b4601746993.

Merged a proper fix now.
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index e40040332bd1..6cfedadca7d8 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -142,9 +142,6 @@ let
 
           # our patches cause the tests to fail
           doCheck = false;
-
-          # patchShebangs corrupts the magic escript shebang+zip files
-          dontPatchShebangs = true;
         })
       );
     in
