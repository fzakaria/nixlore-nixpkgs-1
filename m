From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-sweep: fix build by disabling broken test
Date: Mon, 04 Nov 2024 08:44:57 +0000
Message-ID: <353605.patch.f0668b4886f0@nixpkgs.nixlore.dev>
In-Reply-To: <353605@nixpkgs.nixlore.dev>
References: <353605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353605/commits/f0668b4886f06a09a2be67f0821f472e23a86c55
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-sweep/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-sweep/default.nix b/pkgs/development/tools/rust/cargo-sweep/default.nix
index 8e04ed2bc9f8..323ce9378a24 100644
--- a/pkgs/development/tools/rust/cargo-sweep/default.nix
+++ b/pkgs/development/tools/rust/cargo-sweep/default.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # Requires a rustup toolchain to be installed.
     "--skip check_toolchain_listing_on_multiple_projects"
+    # Does not work with a `--target` build in the environment
+    "--skip empty_project_output"
   ];
 
   meta = with lib; {
