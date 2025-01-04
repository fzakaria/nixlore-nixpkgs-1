From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnet: include sdk name in test names
Date: Sat, 04 Jan 2025 03:15:42 +0000
Message-ID: <370789.patch.4e5ba7e99710@nixpkgs.nixlore.dev>
In-Reply-To: <370789@nixpkgs.nixlore.dev>
References: <370789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370789/commits/4e5ba7e9971020bcd147d25c31f7e85cddafa8bd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 0c97ea6af39b..d328dbf97b7e 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -104,7 +104,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           let
             sdk = finalAttrs.finalPackage;
             built = stdenv.mkDerivation {
-              name = "dotnet-test-${name}";
+              name = "${sdk.name}-test-${name}";
               buildInputs = [ sdk ] ++ buildInputs ++ lib.optional (usePackageSource) sdk.packages;
               # make sure ICU works in a sandbox
               propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
