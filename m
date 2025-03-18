From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btanks: fix build on linux
Date: Tue, 18 Mar 2025 23:57:24 +0000
Message-ID: <390986.c2734977672@nixpkgs.nixlore.dev>
In-Reply-To: <390986@nixpkgs.nixlore.dev>
References: <390986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390986#issuecomment-2734977672
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix for smpeg in https://github.com/NixOS/nixpkgs/pull/391118, but btanks requires non-trivial work to build on Darwin. This is where I got before I decided it wasn’t worth the effort.

1. Apply the following patch, which abuses code injections to fix SCons. The configure check is failing to find SDL because the signature it’s using for `main` is wrong. It needs to be `int main(int argc, char* argv)` not `void main(void)`;
2. Set `CXXFLAGS` to `-std=c++03 -x objective-c++`; and
3. Make X11 conditional on not-Darwin, and remove whatever is trying to link librt, which doesn’t exist on Darwin.

```patch
diff -ur a/SConstruct b/SConstruct
--- a/SConstruct	2025-03-18 19:31:49.308650714 -0400
+++ b/SConstruct	2025-03-18 19:31:32.077240927 -0400
@@ -129,7 +129,7 @@
 	conf.env.Append(LINKFLAGS = ['/SUBSYSTEM:WINDOWS', '/FORCE'])
 	conf.env.Append(LIBS=['SDLmain'])
 
-if not conf.CheckLibWithHeader('SDL', 'SDL.h', 'c++', "SDL_Init(0);", False):
+if not conf.CheckLibWithHeader('SDL', 'SDL.h"\nint main(int argc, char* argv[]) {/*', 'c++', "*/SDL_Init(0);", False):
 	Exit(1)
 	
 
@@ -140,10 +140,10 @@
 	smpeg_lib = 'smpeg_d'
 Export('smpeg_lib')
 
-if not conf.CheckLibWithHeader(smpeg_lib, 'smpeg/smpeg.h', 'c++', "SMPEG_new_data(malloc(42), 42, NULL, 0);", False):
+if not conf.CheckLibWithHeader(smpeg_lib, 'smpeg/smpeg.h"\nint main(int argc, char* argv[]) {/*', 'c++', "*/ SMPEG_new_data(malloc(42), 42, NULL, 0);", False):
 	Exit(1)
 
-if not conf.CheckLibWithHeader('SDL_image', 'SDL_image.h', 'c++', "IMG_Load(0);", False):
+if not conf.CheckLibWithHeader('SDL_image', 'SDL_image.h"\nint main(int argc, char* argv[]) {/*', 'c++', "*/IMG_Load(0);", False):
 	Exit(1)
 
 if not conf.CheckLibWithHeader('vorbisfile', 'vorbis/vorbisfile.h', 'c++', "ov_open(0, 0, 0, 0);", False):
```
