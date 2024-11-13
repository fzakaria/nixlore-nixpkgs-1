From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lima: fix vz driver support
Date: Wed, 13 Nov 2024 18:50:08 +0000
Message-ID: <355729.patch.22631622c609@nixpkgs.nixlore.dev>
In-Reply-To: <355729@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729/commits/22631622c609a7ac344b5ad52d13b2099faf7c22
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, a newer lima fails to start a ubuntu VM with the following
error:

```
vm driver 'vz' needs macOS 13 or later (Hint: try recompiling Lima if
you are seeing this error on macOS 13)
```

While _13 would technically work, the virt library they use has
availability checks up to 15:

https://github.com/search?q=repo%3ACode-Hex%2Fvz+available+15&type=code
---
 pkgs/applications/virtualization/lima/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index e3c915752804..29057cdf7d16 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -8,6 +8,7 @@
 , sigtool
 , makeWrapper
 , nix-update-script
+, apple-sdk_15
 }:
 
 buildGoModule rec {
@@ -26,6 +27,8 @@ buildGoModule rec {
   nativeBuildInputs = [ makeWrapper installShellFiles ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcrun sigtool ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -'
