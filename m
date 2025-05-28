From: "KireinaHoro" <i@jsteward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use find to locate dylib to link
Date: Wed, 28 May 2025 14:00:38 +0000
Message-ID: <411741.patch.f6c188fd6a2c@nixpkgs.nixlore.dev>
In-Reply-To: <411741@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741/commits/f6c188fd6a2c4548ce67a5c7383ae22d278fbb9f
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index b1b227d2dcc2..d1b8aeebf4f8 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -156,11 +156,11 @@ else
 
           # Boot libraries are located differently than other libraries since GHC 9.6, so handle them separately.
           if [[ -x "${bootLibDir}" ]]; then
-            ln -s "${bootLibDir}"/*.dylib $dynamicLinksDir
+            find "${bootLibDir}" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
           fi
 
           for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u); do
-            ln -s $d/*.dylib $dynamicLinksDir
+            find "$d" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
           done
           for f in $packageConfDir/*.conf; do
             # Initially, $f is a symlink to a read-only file in one of the inputs
