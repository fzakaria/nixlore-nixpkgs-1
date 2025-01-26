From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.fetchCargoVendor: set strictDeps and dontConfigure by default
Date: Sun, 26 Jan 2025 23:47:28 +0000
Message-ID: <377164.patch.e96c70a7ff61@nixpkgs.nixlore.dev>
In-Reply-To: <377164@nixpkgs.nixlore.dev>
References: <377164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377164/commits/e96c70a7ff61a9a6b82f3ca7767c5b0ccf7ac872
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 899c799c5fcc..d166cb0c44e6 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -71,6 +71,9 @@ let
         runHook postBuild
       '';
 
+      strictDeps = true;
+
+      dontConfigure = true;
       dontInstall = true;
       dontFixup = true;
 
