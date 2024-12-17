From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] genemichaels: add comment about cargoTestFlags
Date: Tue, 17 Dec 2024 19:08:13 +0000
Message-ID: <365966.patch.cc910e2bc742@nixpkgs.nixlore.dev>
In-Reply-To: <365966@nixpkgs.nixlore.dev>
References: <365966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365966/commits/cc910e2bc7421be139e29eaaaacc10f912dc1c06
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a rationale about why cargoTestFlags is not used.
---
 pkgs/by-name/ge/genemichaels/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index f332cab62f6c..0decad7a3c83 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -18,6 +18,11 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-FjggpBTzxj9AOJjUq5PmbuE/ImmTMpxN0se9uxRy4KQ=";
 
   cargoBuildFlags = [ "--package ${pname}" ];
+  # cargoTestFlags is not used because genemichaels is tightly coupled to the
+  # other crates in the workspace and by not setting it, we run all the tests.
+  # If a dependency crate is failing its tests, we want to know about it. For
+  # example, between versions 0.5.8 and 0.5.12, there was a failing test in one
+  # of the other workspace members that genemichaels depends on.
 
   meta = {
     description = "Even formats macros";
