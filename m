From: "David Thievon" <pdkfan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celeste: adjust librclone-sys path
Date: Tue, 25 Feb 2025 12:08:05 +0000
Message-ID: <384996.patch.e8326cc79a7b@nixpkgs.nixlore.dev>
In-Reply-To: <384996@nixpkgs.nixlore.dev>
References: <384996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384996/commits/e8326cc79a7b77d257dc0f38265b05adab6ed1e5
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celeste/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/celeste/package.nix b/pkgs/by-name/ce/celeste/package.nix
index 70597b7a6d16..48ef60083dde 100644
--- a/pkgs/by-name/ce/celeste/package.nix
+++ b/pkgs/by-name/ce/celeste/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-OBGDnhpVLOPdYhofWfeaueklt7KBkLhM02JNvuvUQ2Q=";
 
   postPatch = ''
-    pushd $cargoDepsCopy/librclone-sys
+    pushd $cargoDepsCopy/librclone-sys-*
     oldHash=$(sha256sum build.rs | cut -d " " -f 1)
     patch -p2 < ${./librclone-path.patch}
     substituteInPlace build.rs \
