From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.xorgserver: fix darwin build
Date: Sun, 29 Dec 2024 15:48:46 +0000
Message-ID: <369158.patch.ce5889efc25d@nixpkgs.nixlore.dev>
In-Reply-To: <369158@nixpkgs.nixlore.dev>
References: <369158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369158/commits/ce5889efc25d7f8d863e7e0fc3237fd242314d42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable libunwind detection as the configure step will detect the
libunwind pkg-config stub but then the code will uses the unimplemented
function unw_strerror.

the pkg-config stub was added in ec40b0453730d7555bccccbd94c8dab9e36f3dd6

(cherry picked from commit 85ddc5dc0b46aa12045382c9d48fa763311c8a1a)
---
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 94158aa99fcd..1d1a10f28249 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -890,6 +890,7 @@ self: super:
         configureFlags = [
           # note: --enable-xquartz is auto
           "CPPFLAGS=-I${./darwin/dri}"
+          "--disable-libunwind" # libunwind on darwin is missing unw_strerror
           "--disable-glamor"
           "--with-default-font-path="
           "--with-apple-application-name=XQuartz"
