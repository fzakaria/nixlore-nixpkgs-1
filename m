From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/iroh/default.nix
Date: Fri, 22 Dec 2023 18:21:43 +0000
Message-ID: <276099.patch.8f63e2cf4ab1@nixpkgs.nixlore.dev>
In-Reply-To: <276099@nixpkgs.nixlore.dev>
References: <276099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276099/commits/8f63e2cf4ab135fa0cf1a8ef3837faf91d303327
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cameron <cameron.j.fyfe@gmail.com>
---
 pkgs/applications/networking/iroh/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 24f7268da572..204969d22eca 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -16,7 +16,9 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-a5Yd//ihJe7Li5JySoOops4UbO+978BRnZk/nBy07Aw=";
   };
 
-  cargoHash = "sha256-X8SJQLqV9CAkIre04ykyAxSI93PbiTFGO1Pk/vvyMJU=";
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+  };
 
   buildInputs = lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks; [
