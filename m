From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-user-share: build in release mode
Date: Fri, 16 May 2025 16:18:29 +0000
Message-ID: <407667.patch.0e6b003828f9@nixpkgs.nixlore.dev>
In-Reply-To: <407667@nixpkgs.nixlore.dev>
References: <407667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407667/commits/0e6b003828f9794aa67bf466fff8c3537fab429c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix log ./result | grep "Building in "` diff, before and after:

```diff
- Message: Building in debug mode
+ Message: Building in release mode
```
---
 pkgs/by-name/gn/gnome-user-share/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
index b49dd59173c8..380fc30360cf 100644
--- a/pkgs/by-name/gn/gnome-user-share/package.nix
+++ b/pkgs/by-name/gn/gnome-user-share/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dmodules_path=${apacheHttpd}/modules"
     "-Dsystemduserunitdir=${placeholder "out"}/etc/systemd/user"
   ];
+  mesonBuildType = "release";
 
   nativeBuildInputs = [
     pkg-config
