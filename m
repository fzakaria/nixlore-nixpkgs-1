From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsync2: fix build
Date: Fri, 04 Apr 2025 07:52:28 +0000
Message-ID: <395957.patch.861dd08ccf92@nixpkgs.nixlore.dev>
In-Reply-To: <395957@nixpkgs.nixlore.dev>
References: <395957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395957/commits/861dd08ccf92e80bd91a67dace55c6b6301485d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zs/zsync2/package.nix b/pkgs/by-name/zs/zsync2/package.nix
index 70a204eafab6..c39eee9baa76 100644
--- a/pkgs/by-name/zs/zsync2/package.nix
+++ b/pkgs/by-name/zs/zsync2/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_ARGS" true)
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   meta = {
     description = "Rewrite of the advanced file download/sync tool zsync";
     homepage = "https://github.com/AppImageCommunity/zsync2";
