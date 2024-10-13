From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: add systemd units to the right location
Date: Sun, 13 Oct 2024 22:31:07 +0000
Message-ID: <348368.patch.ba7b53c49003@nixpkgs.nixlore.dev>
In-Reply-To: <348368@nixpkgs.nixlore.dev>
References: <348368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348368/commits/ba7b53c49003a17933c896da9b4d45c0614e36be
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They will then be moved to `share` by https://nixos.org/manual/nixpkgs/unstable/#move-systemd-user-units.sh
and a symlink will be put in place.
---
 pkgs/by-name/ni/niri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index c41c04dd5dd8..e854c1a4fcc7 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage rec {
     ''
     + lib.optionalString withSystemd ''
       install -Dm0755 resources/niri-session -t $out/bin
-      install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
+      install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/lib/systemd/user
     '';
 
   env = {
