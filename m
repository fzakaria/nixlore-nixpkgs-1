From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] transmission_4-{qt,gtk}: fix build on darwin
Date: Sat, 02 Dec 2023 12:23:45 +0000
Message-ID: <271650.patch.86e671a40218@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650/commits/86e671a40218eff7208b31a890876cf9fb54cb86
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 027564ae7a01..19d32ca6e9df 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     ] ++ lib.optionals stdenv.isDarwin [
       # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
       "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+      # qt translation generation segfaults
+      "-DENABLE_NLS=OFF"
     ];
 
   postPatch = ''
