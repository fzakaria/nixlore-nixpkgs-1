From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lix: support `docCargoLock` propagation to `lix-doc`
Date: Sun, 09 Jun 2024 16:56:20 +0000
Message-ID: <318577.patch.dccc9491ea57@nixpkgs.nixlore.dev>
In-Reply-To: <318577@nixpkgs.nixlore.dev>
References: <318577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318577/commits/dccc9491ea57e0379e2d6c72164b34f14bae7a1c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, we can pass also a Cargo.lock from the Lix entrypoint.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
index 01e2e8374f41..d36742a00752 100644
--- a/pkgs/tools/package-management/lix/common.nix
+++ b/pkgs/tools/package-management/lix/common.nix
@@ -11,6 +11,7 @@
     inherit hash;
   },
   docCargoHash ? null,
+  docCargoLock ? null,
   patches ? [ ],
   maintainers ? lib.teams.lix.members,
 }@args:
@@ -69,6 +70,7 @@ assert (hash == null) -> (src != null);
     inherit src;
     version = "${version}${suffix}";
     cargoHash = docCargoHash;
+    cargoLock = docCargoLock;
   },
 
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
@@ -83,6 +85,7 @@ assert (hash == null) -> (src != null);
   stateDir,
   storeDir,
 }:
+assert lib.assertMsg (docCargoHash != null || docCargoLock != null) "Either `lix-doc`'s cargoHash using `docCargoHash` or `lix-doc`'s `cargoLock.lockFile` using `docCargoLock` must be set!";
 stdenv.mkDerivation {
   pname = "lix";
 
