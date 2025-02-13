From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: build bpfel-unknown-none and bpfeb-unknown-none
Date: Thu, 13 Feb 2025 07:39:37 +0000
Message-ID: <381669.patch.ca8ee814d69c@nixpkgs.nixlore.dev>
In-Reply-To: <381669@nixpkgs.nixlore.dev>
References: <381669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381669/commits/ca8ee814d69cc245a25cf08c15605959e92d41b6
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/compilers/rust/rustc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index d7a1ee625f9c..3ac1004c95c1 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -162,6 +162,8 @@ stdenv.mkDerivation (finalAttrs: {
           ]
           ++ optionals (!fastCross) [
             "wasm32-unknown-unknown"
+            "bpfel-unknown-none"
+            "bpfeb-unknown-none"
 
             # (build!=target): When cross-building a compiler we need to add
             # the build platform as well so rustc can compile build.rs
