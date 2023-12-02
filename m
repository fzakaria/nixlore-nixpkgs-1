From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-crev: 0.25.4 -> 0.25.5
Date: Sat, 02 Dec 2023 13:35:21 +0000
Message-ID: <271666.patch.64574affeae7@nixpkgs.nixlore.dev>
In-Reply-To: <271666@nixpkgs.nixlore.dev>
References: <271666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271666/commits/64574affeae75424f837b34cdca64410d6fa3423
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/rust/cargo-crev/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-crev/default.nix b/pkgs/development/tools/rust/cargo-crev/default.nix
index 30a2fd44eab5..c952d80323b2 100644
--- a/pkgs/development/tools/rust/cargo-crev/default.nix
+++ b/pkgs/development/tools/rust/cargo-crev/default.nix
@@ -14,16 +14,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-crev";
-  version = "0.25.4";
+  version = "0.25.5";
 
   src = fetchFromGitHub {
     owner = "crev-dev";
     repo = "cargo-crev";
     rev = "v${version}";
-    sha256 = "sha256-cXGZhTLIxR9VHrQT+unbl69AviiQ6FCOJTdOP/4fRYI=";
+    sha256 = "sha256-Pp+D2s7kj+atMc5En+7v3KIYNCAscmDO1LK6x+ctyvY=";
   };
 
-  cargoHash = "sha256-H/5OZCnshGOUKVaBTbFAiMpYdsNC/96gV+rOgiuwDYc=";
+  # The package depends on "index-guix", which is (in the Cargo.toml) a path
+  # dependency, but the repository does not ship that dependency.
+  #
+  # Upstream Issue: https://github.com/crev-dev/cargo-crev/issues/694
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "debcargo" ];
+
+  cargoHash = "sha256-115OZCnshGOUKVaBTbFAiMpYdsNC/96gV+rOgiuwDYc=";
 
   preCheck = ''
     export HOME=$(mktemp -d)
