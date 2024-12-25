From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pinact: set CGO_ENABLED=0
Date: Wed, 25 Dec 2024 07:47:57 +0000
Message-ID: <368078.patch.c6a2750e4117@nixpkgs.nixlore.dev>
In-Reply-To: <368078@nixpkgs.nixlore.dev>
References: <368078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368078/commits/c6a2750e4117341344cda6a82d228d77e82c9f91
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets 0 in the release

https://github.com/suzuki-shunsuke/pinact/blob/v1.0.0/.goreleaser.yml#L13

nixpkgs sets 1 by default

https://github.com/NixOS/nixpkgs/blob/471addceb995f4f9e84618c471d07c97597da2c5/doc/languages-frameworks/go.section.md?plain=1#L252
---
 pkgs/by-name/pi/pinact/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 9ec8b7888ebc..55d97614e117 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -22,6 +22,8 @@ buildGoModule {
 
   vendorHash = "sha256-AFlkzs5mL/x9CwfF2apLcQbiu60GD33oFH6lQDHAL1M=";
 
+  env.CGO_ENABLED = 0;
+
   doCheck = true;
 
   nativeInstallCheckInputs = [
