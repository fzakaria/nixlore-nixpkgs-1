From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] akkoma: do not allow additional arguments
Date: Thu, 13 Mar 2025 17:18:45 +0000
Message-ID: <389560.patch.da4fab58350c@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/da4fab58350c2196ac2431927a4e8978e0519832
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f12f8cfc592f91c34b55e8382dceeb0476cae0a)
---
 pkgs/servers/akkoma/default.nix | 1 -
 pkgs/top-level/all-packages.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index 02bce284d06a..7b480f68a413 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -6,7 +6,6 @@
   file,
   nixosTests,
   nix-update-script,
-  ...
 }:
 
 beamPackages.mixRelease rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaedb8240105..a760ebaa3d9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -910,7 +910,6 @@ with pkgs;
   };
 
   akkoma = callPackage ../servers/akkoma {
-    elixir = beam_nox.packages.erlang_26.elixir_1_16;
     beamPackages = beam_nox.packages.erlang_26.extend (self: super: {
       elixir = self.elixir_1_16;
       rebar3 = self.rebar3WithPlugins {
