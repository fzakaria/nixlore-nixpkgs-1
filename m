From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "mcumgr-client.updateScript: drop"
Date: Tue, 06 Aug 2024 19:11:32 +0000
Message-ID: <332799.patch.4bf8e061817c@nixpkgs.nixlore.dev>
In-Reply-To: <332799@nixpkgs.nixlore.dev>
References: <332799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332799/commits/4bf8e061817c77f22440b21252322a78d853cca6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit eecd125eeab7a1ce44277e6b3020aa39cd818f1b.

The update script should work now, because upstream includes a
lockfile.
---
 pkgs/by-name/mc/mcumgr-client/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mc/mcumgr-client/package.nix b/pkgs/by-name/mc/mcumgr-client/package.nix
index 5f2cc723fcb9..f8909e8e2018 100644
--- a/pkgs/by-name/mc/mcumgr-client/package.nix
+++ b/pkgs/by-name/mc/mcumgr-client/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   pkg-config,
   udev,
   stdenv,
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-9jlthe7YQJogcjGv+TOk+O2YW3Xrq6h9tTjXdKHG99k=";
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs =
