From: "Scott Dier" <scott@dier.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pgrx: Call cargo pgrx instead of cargo-pgrx.
Date: Sat, 25 May 2024 22:30:50 +0000
Message-ID: <314697.patch.7edcd0520861@nixpkgs.nixlore.dev>
In-Reply-To: <314697@nixpkgs.nixlore.dev>
References: <314697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314697/commits/7edcd052086163080156e520f3c07fbb2a95fcc6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version check in pgrx 0.11.3 depends on the 'CARGO' environment
variable which is not set unless 'cargo pgrx' is called.

(cherry picked from commit a13e0070ff69d23d920c09fd1202bb3b47ffbad0)
---
 pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 6aae84d3463b..f75bab143936 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -119,7 +119,7 @@ let
 
       NIX_PGLIBDIR="${postgresql}/lib" \
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
-      cargo-pgrx pgrx package \
+      cargo pgrx package \
         --pg-config ${postgresql}/bin/pg_config \
         ${maybeDebugFlag} \
         --features "${builtins.concatStringsSep " " buildFeatures}" \
