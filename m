From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] akkoma: do not allow additional arguments
Date: Tue, 11 Feb 2025 15:40:14 +0000
Message-ID: <381201.patch.7f12f8cfc592@nixpkgs.nixlore.dev>
In-Reply-To: <381201@nixpkgs.nixlore.dev>
References: <381201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381201/commits/7f12f8cfc592f91c34b55e8382dceeb0476cae0a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 51c917dffea8..2a9d9d042b5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -914,7 +914,6 @@ with pkgs;
   };
 
   akkoma = callPackage ../servers/akkoma {
-    elixir = beam_nox.packages.erlang_26.elixir_1_16;
     beamPackages = beam_nox.packages.erlang_26.extend (self: super: {
       elixir = self.elixir_1_16;
       rebar3 = self.rebar3WithPlugins {
