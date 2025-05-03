From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spacecookie: 1.0.0.2 -> 1.0.0.3
Date: Sat, 03 May 2025 17:24:57 +0000
Message-ID: <403968.patch.e6057cf72c4f@nixpkgs.nixlore.dev>
In-Reply-To: <403968@nixpkgs.nixlore.dev>
References: <403968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403968/commits/e6057cf72c4f786077027c918d88609a31f333e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security relevant fix
https://github.com/sternenseemann/spacecookie/releases/tag/1.0.0.3

(cherry picked from commit 772f418aa57dd380ad02dc2e72553fa2938d4ffb)
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index afa9eb1a79ff..09fac531608b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2200,6 +2200,10 @@ self: super:
   feed = dontCheck super.feed;
 
   spacecookie = overrideCabal (old: {
+    # Security relevant patch update
+    version = "1.0.0.3";
+    sha256 = "1kzzbq22dk277jcx04w154y4vwa92zmnf40jcbgiihkz5rvisix0";
+
     buildTools = (old.buildTools or [ ]) ++ [ pkgs.buildPackages.installShellFiles ];
     # let testsuite discover the resulting binary
     preCheck =
