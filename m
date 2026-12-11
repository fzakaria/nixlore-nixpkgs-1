From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.31.0 -> 2.32.0
Date: Fri, 11 Dec 2026 22:24:02 +0000
Message-ID: <601059.patch.9de4120bd974@nixpkgs.nixlore.dev>
In-Reply-To: <601059@nixpkgs.nixlore.dev>
References: <601059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601059/commits/9de4120bd9744f077fffedfebee4bb8cd207b5b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaf package miracle-wm is not compatible with it, and since I gave up on it, nobody else has stepped up to maintain it.
Marking it borked, let's see if anyone complains ig...

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/mi/miracle-wm/package.nix | 2 ++
 pkgs/servers/mir/default.nix           | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index a2708710cbe2..3925000a227e 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -154,5 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "miracle-wm";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    # With Mir 2.32.0: src/renderer.h:67:10: error: invalid covariant return type for 'virtual std::unique_ptr<mir::graphics::Framebuffer> miracle::Renderer::render(const mir::graphics::RenderableList&) const'
+    broken = true;
   };
 })
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 051ae7a0ddcf..32a54be7964b 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.31.0";
-    hash = "sha256-cBKKTu3Z6/SvE1TAcEHuLdSP9v43sw4v2YQlmFBSwPI=";
+    version = "2.32.0";
+    hash = "sha256-gIv45bw1UmrmNTMHZCf13skZT2ucp/fyyzSyEKFIGgo=";
     cargoHash = "sha256-w4KLBUJBfdNn0zN9bPBM/rCIsK+ofzlCR/C/uYfZU3E=";
   };
 
