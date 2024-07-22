From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: set sysconfdir as /etc
Date: Mon, 22 Jul 2024 23:12:52 +0000
Message-ID: <329269.patch.efc50b7e8252@nixpkgs.nixlore.dev>
In-Reply-To: <329269@nixpkgs.nixlore.dev>
References: <329269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329269/commits/efc50b7e8252d83121c4d134e8bc3044cc7ab1c8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes issue 329258
---
 pkgs/applications/video/mpv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 965baf2abb96..b9ae5bbd323c 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -181,6 +181,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   mesonFlags =
     [
+      "--sysconfdir=/etc"
       (lib.mesonOption "default_library" "shared")
       (lib.mesonBool "libmpv" true)
       (lib.mesonEnable "libarchive" archiveSupport)
