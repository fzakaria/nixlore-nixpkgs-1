From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] rebar3: don't patchShebangs
Date: Sun, 06 Jul 2025 09:22:21 +0000
Message-ID: <422890.patch.41d70b192f32@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/41d70b192f32f4740287a081711a4b4601746993
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building Erlang things.
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 6cfedadca7d8..e40040332bd1 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -142,6 +142,9 @@ let
 
           # our patches cause the tests to fail
           doCheck = false;
+
+          # patchShebangs corrupts the magic escript shebang+zip files
+          dontPatchShebangs = true;
         })
       );
     in
