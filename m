From: "Scott Techau" <scott.techau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Ensure array expansion is double quoted
Date: Thu, 11 Jul 2024 18:22:32 +0000
Message-ID: <326365.patch.7d59266d33e9@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365/commits/7d59266d33e95635f5c0882101cf9be082251882
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/cargo-build-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 6fe2dc05e5e4..37f0b49abb14 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -44,7 +44,7 @@ cargoBuildHook() {
         ${cargoBuildNoDefaultFeaturesFlag} \
         ${cargoBuildFeaturesFlag} \
         ${cargoBuildFlags} \
-        ${cargoBuildFlagsArray[@]}
+        ${cargoBuildFlagsArray+"${cargoBuildFlagsArray[@]}"}
     )
 
     if [ ! -z "${buildAndTestSubdir-}" ]; then
