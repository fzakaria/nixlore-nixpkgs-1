From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-info: fix build
Date: Thu, 29 Aug 2024 11:02:37 +0000
Message-ID: <338155.patch.db76f07164a3@nixpkgs.nixlore.dev>
In-Reply-To: <338155@nixpkgs.nixlore.dev>
References: <338155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338155/commits/db76f07164a3a013e7c84a1ab5773297e0836850
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-info/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-info/default.nix b/pkgs/development/tools/rust/cargo-info/default.nix
index c2892ab70783..096ef8f764e9 100644
--- a/pkgs/development/tools/rust/cargo-info/default.nix
+++ b/pkgs/development/tools/rust/cargo-info/default.nix
@@ -18,6 +18,9 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-02Zkp7Vc1M5iZsG4iJL30S73T2HHg3lqrPJ9mW3FOuk=";
   };
 
+  # upstream uses `#![deny(warnings)]` which breaks our build
+  RUSTFLAGS = "--cap-lints allow";
+
   cargoHash = "sha256-zp7qklME28HNGomAcQgrEi7W6zQ1QCJc4FjxtnKySUE=";
 
   nativeBuildInputs = [
