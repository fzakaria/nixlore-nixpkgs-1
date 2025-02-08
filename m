From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zerotierone: remove obsolete darwin MACOSX_DEPLOYMENT_TARGET=10.13
Date: Sat, 08 Feb 2025 20:55:57 +0000
Message-ID: <380453.patch.9ce2e25ecb49@nixpkgs.nixlore.dev>
In-Reply-To: <380453@nixpkgs.nixlore.dev>
References: <380453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380453/commits/9ce2e25ecb49ac5506d3b7bfe395018dc883f822
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs minimum is 11.3, so this shouldn't be necessary.
---
 pkgs/by-name/ze/zerotierone/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
index 923ae4533c35..80390483409f 100644
--- a/pkgs/by-name/ze/zerotierone/package.nix
+++ b/pkgs/by-name/ze/zerotierone/package.nix
@@ -77,11 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then
       ''
         makeFlagsArray+=("ARCH_FLAGS=") # disable multi-arch build
-        if ! grep -q MACOS_VERSION_MIN=10.13 make-mac.mk; then
-          echo "You may need to update MACOSX_DEPLOYMENT_TARGET to match the value in make-mac.mk"
-          exit 1
-        fi
-        (cd rustybits && MACOSX_DEPLOYMENT_TARGET=10.13 cargo build -p zeroidc --release)
+        (cd rustybits && cargo build -p zeroidc --release)
 
         cp \
           ./rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a \
