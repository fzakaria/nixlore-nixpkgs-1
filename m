From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] mynewt-newt: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:49 +0000
Message-ID: <371310.patch.7d9c19c00d5f@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/7d9c19c00d5f0a36dfd8b97baaf5d98c31114c08
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mynewt-newt/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/my/mynewt-newt/package.nix b/pkgs/by-name/my/mynewt-newt/package.nix
index 524c27ad29e0..fcaf7d410fc4 100644
--- a/pkgs/by-name/my/mynewt-newt/package.nix
+++ b/pkgs/by-name/my/mynewt-newt/package.nix
@@ -19,10 +19,6 @@ buildGoModule rec {
 
   doCheck = false;
 
-  # CGO_ENABLED=0 required for mac - "error: 'TARGET_OS_MAC' is not defined, evaluates to 0"
-  # https://github.com/shirou/gopsutil/issues/976
-  env.CGO_ENABLED = if stdenv.hostPlatform.isLinux then 1 else 0;
-
   meta = with lib; {
     homepage = "https://mynewt.apache.org/";
     description = "Build and package management tool for embedded development";
