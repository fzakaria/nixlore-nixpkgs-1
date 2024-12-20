From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.fetchCargoVendor: pass proxy-related environment variables
Date: Fri, 20 Dec 2024 12:08:49 +0000
Message-ID: <366788.patch.7d89a29973f2@nixpkgs.nixlore.dev>
In-Reply-To: <366788@nixpkgs.nixlore.dev>
References: <366788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366788/commits/7d89a29973f2294a8483629c8aae18fab145a582
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 899c799c5fcc..d585eb8cb6f4 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -53,6 +53,8 @@ let
     {
       name = "${name}-vendor-staging";
 
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
       nativeBuildInputs = [
         fetchCargoVendorUtil
         nix-prefetch-git
