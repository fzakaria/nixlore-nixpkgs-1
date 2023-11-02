From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cairo-lang: 2.4.0 -> 2.5.4
Date: Thu, 02 Nov 2023 04:05:13 +0000
Message-ID: <264932.patch.317870f86007@nixpkgs.nixlore.dev>
In-Reply-To: <264932@nixpkgs.nixlore.dev>
References: <264932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264932/commits/317870f86007aecc962a4e0f8bd820595722ae99
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/starkware-libs/cairo/releases/tag/v2.4.1
https://github.com/starkware-libs/cairo/releases/tag/v2.4.2
https://github.com/starkware-libs/cairo/releases/tag/v2.4.3
https://github.com/starkware-libs/cairo/releases/tag/v2.4.4
https://github.com/starkware-libs/cairo/releases/tag/v2.5.0
https://github.com/starkware-libs/cairo/releases/tag/v2.5.1
https://github.com/starkware-libs/cairo/releases/tag/v2.5.2
https://github.com/starkware-libs/cairo/releases/tag/v2.5.3
https://github.com/starkware-libs/cairo/releases/tag/v2.5.4
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/development/compilers/cairo/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/cairo/default.nix b/pkgs/development/compilers/cairo/default.nix
index 0e7283e52caa..51b6c641da94 100644
--- a/pkgs/development/compilers/cairo/default.nix
+++ b/pkgs/development/compilers/cairo/default.nix
@@ -6,21 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cairo";
-  version = "2.4.0";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "starkware-libs";
     repo = "cairo";
     rev = "v${version}";
-    hash = "sha256-5bCPklk9u21/9cZYisszK0Lo7is9+iFrQxve41Fy5hg=";
+    hash = "sha256-ctb5VingMczzHLyyEjKgFKNAZI3/fqzjFW/RQGDSsyQ=";
   };
 
-  cargoPatches = [
-    # Upstream Cargo.lock is not up-to-date.
-    # https://github.com/starkware-libs/cairo/issues/4530
-    ./ensure-consistency-of-cargo-lock.patch
-  ];
-  cargoHash = "sha256-YCW6nwmUXMiP65QHCH6k29672gIkuz+MCmTqI+qaOyA=";
+  cargoHash = "sha256-T21GuGQaX/VD907MEGp68bQPXrRK0it4o1nLEdHwTsE=";
 
   nativeCheckInputs = [
     rustfmt
