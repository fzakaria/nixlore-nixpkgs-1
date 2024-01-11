From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] readline: Temporarily use older version of the patch
Date: Thu, 11 Jan 2024 00:10:31 +0000
Message-ID: <280150.patch.6fd65ff4fab6@nixpkgs.nixlore.dev>
In-Reply-To: <280150@nixpkgs.nixlore.dev>
References: <280150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280150/commits/6fd65ff4fab699179e42bfa76382e0d18e65233d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d6162d7857e76cf07fa5313451e7e8936f894594 did the "proper" work of fixing
the MinGW readline build, but won't work without
9cc3559a406209a55b4a78ae473214b378a8a029 which adds upstream-provided
patches but is only `staging-23.11`.

The older version of this patch however doesn't rely on p2-p7 so it will
work for now. `staging-23.11` will revert this because it does have
those patches.

The urgency is because this blocks Nix Windows development.

(cherry picked from commit cd76713d42c93b125e4b935e9e3a133754056d90)
---
 pkgs/development/libraries/readline/8.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index 72e3370576e7..274938145ccd 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -54,9 +54,9 @@ stdenv.mkDerivation rec {
     })
     (fetchpatch {
       name = "0003-fd_set.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/35830ab27e5ed35c2a8d486961ab607109f5af50/mingw-w64-readline/0003-fd_set.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0003-fd_set.patch";
       stripLen = 1;
-      hash = "sha256-UiaXZRPjKecpSaflBMCphI2kqOlcz1JkymlCrtpMng4=";
+      hash = "sha256-MlsX5JYp1PHD25uuVnDKJWEquegUN3dkj9fhjQX51/M=";
     })
     (fetchpatch {
       name = "0004-locale.patch";
