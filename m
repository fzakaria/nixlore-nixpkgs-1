From: "TheAllSeeingOwl" <43109743+TheAllSeeingOwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Mon, 07 Jul 2025 20:46:08 +0000
Message-ID: <423310.patch.3bd19334da62@nixpkgs.nixlore.dev>
In-Reply-To: <423310@nixpkgs.nixlore.dev>
References: <423310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423310/commits/3bd19334da62ca165a5e1d19945b8d2d028dc293
X-GitHub-Login: TheAllSeeingOwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some plugins (for example ReaImGui) when installed give this error upon Reaper startup: swell: dlopen() failed: libgtk-3.so.0: cannot open shared object file: No such file or directory

The problem is that the built reaper package does not include gtk3 in the lib.makeLibraryPath function and reaper cannot find the libgtk library.
---
 pkgs/applications/audio/reaper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index a2fcd05f28ee..5aa9a7a112f8 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation rec {
           --prefix LD_LIBRARY_PATH : "${
             lib.makeLibraryPath [
               curl
+              gtk3
               lame
               libxml2
               ffmpeg
