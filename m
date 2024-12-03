From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetch-cargo-vendor: make arguments explicit
Date: Tue, 03 Dec 2024 12:40:43 +0000
Message-ID: <361437.patch.79b798ec3eaa@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437/commits/79b798ec3eaa843a9eb8a89cb513e30fd962eccf
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 899c799c5fcc..b7380472b778 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -32,8 +32,15 @@ let
 in
 
 {
+  pname ? null,
+  version ? null,
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
+  src ? null,
+  srcs ? [ ],
+  patches ? [ ],
+  sourceRoot ? "",
+  cargoRoot ? "",
   nativeBuildInputs ? [ ],
   ...
 }@args:
