From: "Pizmovc" <pizmovc@kalu.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aichat: Fix build on MacOS
Date: Tue, 14 Nov 2023 07:36:31 +0000
Message-ID: <267390.patch.97c970ac1941@nixpkgs.nixlore.dev>
In-Reply-To: <267390@nixpkgs.nixlore.dev>
References: <267390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267390/commits/97c970ac19410a4e1ccfc3b23480a31181f3101f
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build inputs were missing the AppKit AppleSDK Framework.

For reference, the reported error when building the package was
'note: ld: framework not found AppKit'.
---
 pkgs/tools/misc/aichat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/aichat/default.nix b/pkgs/tools/misc/aichat/default.nix
index 6ec48a78fcf9..9e2da6df2764 100644
--- a/pkgs/tools/misc/aichat/default.nix
+++ b/pkgs/tools/misc/aichat/default.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreFoundation
     darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.AppKit
   ];
 
   meta = with lib; {
