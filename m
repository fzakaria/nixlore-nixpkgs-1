From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: fix non-cross builds
Date: Fri, 28 Mar 2025 19:46:54 +0000
Message-ID: <394090.patch.29287c93cc7b@nixpkgs.nixlore.dev>
In-Reply-To: <394090@nixpkgs.nixlore.dev>
References: <394090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394090/commits/29287c93cc7b9c702a0dc0faac36965d0a174f7b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index d54c9e709267..22393aa606be 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -121,8 +121,10 @@ stdenv.mkDerivation rec {
         ]
         ++ lib.optional enableFIPS "--enable-fips"
         ++ lib.optional stdenv.hostPlatform.isDarwin "--clang"
-        ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+        ++ lib.optionals (target_system != stdenv.buildPlatform.uname.system) [
           "-DOS=${target_system}"
+        ]
+        ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
           "--disable-tests"
         ];
     in
