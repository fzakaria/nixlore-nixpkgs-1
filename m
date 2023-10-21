From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release.nix: remove unused withs
Date: Sat, 21 Oct 2023 09:12:19 +0000
Message-ID: <262497.patch.2e4decfd990e@nixpkgs.nixlore.dev>
In-Reply-To: <262497@nixpkgs.nixlore.dev>
References: <262497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262497/commits/2e4decfd990ef81bd36615f422c27d36e9f7fb76
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index abaa7ef9a711..562a72f220a9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -57,8 +57,6 @@ let
   makeIso =
     { module, type, system, ... }:
 
-    with import ./.. { inherit system; };
-
     hydraJob ((import lib/eval-config.nix {
       inherit system;
       modules = makeModules module {
@@ -81,8 +79,6 @@ let
   makeSystemTarball =
     { module, maintainers ? ["viric"], system }:
 
-    with import ./.. { inherit system; };
-
     let
 
       config = (import lib/eval-config.nix {
