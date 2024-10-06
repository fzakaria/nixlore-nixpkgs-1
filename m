From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lowdown: disable sandbox on x86_64-darwin
Date: Sun, 06 Oct 2024 19:47:18 +0000
Message-ID: <346933.patch.de8f2d2c7403@nixpkgs.nixlore.dev>
In-Reply-To: <346933@nixpkgs.nixlore.dev>
References: <346933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346933/commits/de8f2d2c740378e94823c67a9b5d81e92b6dcfe7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index e898d7326964..688920568c23 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which dieHook ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     echo 'HAVE_SANDBOX_INIT=0' > configure.local
   '';
 
