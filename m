From: "nyawox" <git@dof.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitwarden-desktop: add desktop_proxy
Date: Wed, 15 Jan 2025 13:56:49 +0000
Message-ID: <374068.patch.6fd0382c80e1@nixpkgs.nixlore.dev>
In-Reply-To: <374068@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068/commits/6fd0382c80e18f0883709fb5a6bf9f40bc671a62
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 5c0a43804cd6..20ffb795e636 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -115,6 +115,10 @@ buildNpmPackage rec {
     pushd apps/desktop/desktop_native/napi
     npm run build
     popd
+
+    pushd apps/desktop/desktop_native/proxy
+    cargo build --bin desktop_proxy --release
+    popd
   '';
 
   postBuild = ''
@@ -154,7 +158,8 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
+    mkdir -p $out/bin
+    cp -r apps/desktop/desktop_native/target/release/desktop_proxy $out/bin
 
     pushd apps/desktop/dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
     mkdir -p $out/opt/Bitwarden
