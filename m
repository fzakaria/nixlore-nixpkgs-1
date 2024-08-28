From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinocchio: ease use from upstream flake
Date: Wed, 28 Aug 2024 14:00:15 +0000
Message-ID: <337942.patch.497b0b952b49@nixpkgs.nixlore.dev>
In-Reply-To: <337942@nixpkgs.nixlore.dev>
References: <337942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337942/commits/497b0b952b4958be286cbd093238cbc37b2f576d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the forthcoming upstream flake, src is overriden with current repo
version, and models/example-robot-data does not exist, because it is a
submodule.
---
 pkgs/development/libraries/pinocchio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index f9adc852435d..e03ac9ee854d 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # example-robot-data models are used in checks.
     # Upstream provide them as git submodule, but we can use our own version instead.
-    rmdir models/example-robot-data
+    test -d models/example-robot-data && rmdir models/example-robot-data
     ln -s ${example-robot-data.src} models/example-robot-data
 
     # allow package:// uri use in examples
