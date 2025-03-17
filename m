From: "Karl Ericsson" <git@services.karlericsson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trippy: avoid building example binaries
Date: Mon, 17 Mar 2025 13:30:45 +0000
Message-ID: <390669.patch.36bd42bca91f@nixpkgs.nixlore.dev>
In-Reply-To: <390669@nixpkgs.nixlore.dev>
References: <390669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390669/commits/36bd42bca91fad276214fe5608a22176276f421f
X-GitHub-Login: KarlEricsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the default behavior of building example binaries "hello-world"
and "traceroute". The latter is particularly problematic as it conflicts
with the system's traceroute binary.

Related: https://github.com/fujiapple852/trippy/pull/1503
---
 pkgs/by-name/tr/trippy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/trippy/package.nix b/pkgs/by-name/tr/trippy/package.nix
index 9df1eb487f23..a4fc54a9a0ac 100644
--- a/pkgs/by-name/tr/trippy/package.nix
+++ b/pkgs/by-name/tr/trippy/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-+PaSLq++tKA6dy4CI1EYrEDdXi2TI9XHjvMLfwDp/HA=";
 
+  cargoBuildFlags = [ "--package trippy" ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     local INSTALL="$out/bin/trip"
     installShellCompletion --cmd trip \
