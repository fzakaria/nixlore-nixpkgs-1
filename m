From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] espanso: expose waylandSupport for use in module
Date: Thu, 10 Jul 2025 01:22:28 +0000
Message-ID: <423931.patch.b335e2a3baba@nixpkgs.nixlore.dev>
In-Reply-To: <423931@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931/commits/b335e2a3baba914a556743d6a42e79203e802e8b
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espanso/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index f159d228a3e4..2bf5508cb431 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -123,6 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       '';
 
   passthru = {
+    inherit waylandSupport;
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       inherit (finalAttrs) version;
