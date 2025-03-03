From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] turbo: fix building on rust 1.82
Date: Mon, 03 Mar 2025 12:56:59 +0000
Message-ID: <386716.patch.f31fe52176e5@nixpkgs.nixlore.dev>
In-Reply-To: <386716@nixpkgs.nixlore.dev>
References: <386716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386716/commits/f31fe52176e5265dec9bf01c14ae04251d16eaad
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 0a5e503396e2..f508edb4abdf 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -27,6 +27,12 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-wXQY9W15J7+Plv3IvB8XaZd+Hn0TP2qDOB36bPJwfpY=";
   };
 
+  # Fix building on Rust 1.82
+  # https://github.com/rust-lang/rust/issues/82901
+  postPatch = ''
+    sed -i '1s/^/\#\!\[feature\(option_get_or_insert_default\)\]\n/' crates/turborepo-lib/src/lib.rs
+  '';
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-L56ubw2tQ3y2KBbbnUdnS9xZzQNMDKdCzKC0n12yl6o=";
 
