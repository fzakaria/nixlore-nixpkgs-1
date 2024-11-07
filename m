From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin: fix SDK overlays for macOS SDK < 11
Date: Thu, 07 Nov 2024 18:04:44 +0000
Message-ID: <354286.patch.ad625dd17211@nixpkgs.nixlore.dev>
In-Reply-To: <354286@nixpkgs.nixlore.dev>
References: <354286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354286/commits/ad625dd17211a42d6e19513e61bdf1382bb89602
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite impressive that this worked up until now.

Co-authored-by: Lily Foster <lily@lily.flowers>
---
 pkgs/stdenv/darwin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 35ad94c41633..6f8ffaec92f1 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1273,7 +1273,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 patch
                 ;
 
-              "apple-sdk_${sdkMajorVersion}" = self.apple-sdk;
+              # TODO: Simplify when dropping support for macOS < 11.
+              "apple-sdk_${builtins.replaceStrings [ "." ] [ "_" ] sdkMajorVersion}" = self.apple-sdk;
 
               darwin = super.darwin.overrideScope (
                 _: _:
