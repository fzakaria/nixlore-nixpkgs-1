From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pinact: exclude bin/gen-jsonschema
Date: Wed, 25 Dec 2024 07:48:03 +0000
Message-ID: <368078.patch.b3ecbffa39c8@nixpkgs.nixlore.dev>
In-Reply-To: <368078@nixpkgs.nixlore.dev>
References: <368078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368078/commits/b3ecbffa39c803992f68d0fd80106ba053390c01
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which was introduced in version 1.1.2
However it looks like a project internal tool

For example, homebrew did not include it
https://github.com/Homebrew/homebrew-core/blob/2e88df3e7a7a39f4d0cd462a0f46d73861d7af8d/Formula/p/pinact.rb#L20-L28
---
 pkgs/by-name/pi/pinact/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index c310b752a0ee..f09487dcc088 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -43,6 +43,10 @@ buildGoModule {
     "-X main.version=${version} -X main.commit=v${version}"
   ];
 
+  subPackages = [
+    "cmd/pinact"
+  ];
+
   meta = {
     inherit mainProgram;
     description = "Pin GitHub Actions versions";
