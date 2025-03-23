From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsky-cli: migrate to finalAttrs
Date: Sun, 23 Mar 2025 21:26:00 +0000
Message-ID: <392517.patch.651c80c6a311@nixpkgs.nixlore.dev>
In-Reply-To: <392517@nixpkgs.nixlore.dev>
References: <392517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392517/commits/651c80c6a31143cbf4efa403c84d29c2ef28fffe
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsky-cli/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bs/bsky-cli/package.nix b/pkgs/by-name/bs/bsky-cli/package.nix
index d03fe6ba18e8..3a521dc04beb 100644
--- a/pkgs/by-name/bs/bsky-cli/package.nix
+++ b/pkgs/by-name/bs/bsky-cli/package.nix
@@ -6,17 +6,14 @@
   versionCheckHook,
   nix-update-script,
 }:
-let
-  version = "0.0.73";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "bsky-cli";
-  inherit version;
+  version = "0.0.73";
 
   src = fetchFromGitHub {
     owner = "mattn";
     repo = "bsky";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GTuF/ZbZ84tTcbjp8eXKdpUGCsOkg2rxEcslKTsgpu4=";
   };
 
@@ -41,9 +38,9 @@ buildGoModule {
   meta = {
     description = "A cli application for bluesky social";
     homepage = "https://github.com/mattn/bsky";
-    changelog = "https://github.com/mattn/bsky/releases/tag/v${version}";
+    changelog = "https://github.com/mattn/bsky/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ isabelroses ];
     mainProgram = "bsky";
   };
-}
+})
