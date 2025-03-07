From: "souxd" <51197853+souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_mixer: Update dependency
Date: Fri, 07 Mar 2025 09:35:13 +0000
Message-ID: <387838.patch.438d9185512e@nixpkgs.nixlore.dev>
In-Reply-To: <387838@nixpkgs.nixlore.dev>
References: <387838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387838/commits/438d9185512e1ec47b1e1fd416b7576989be8862
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream prefers libxmp over libmodplug now. Also, the package wasn't working with libmodplug, because it needs a build flag to build with libmodplug support in place of libxmp. It could be an option if someone is interested in implementing
---
 pkgs/by-name/sd/SDL2_mixer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
index 228f35554a70..a20d57de202c 100644
--- a/pkgs/by-name/sd/SDL2_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL2_mixer/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flac,
   fluidsynth,
-  libmodplug,
   libogg,
   libvorbis,
   mpg123,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     flac
     fluidsynth
-    libmodplug
     libogg
     libvorbis
     mpg123
