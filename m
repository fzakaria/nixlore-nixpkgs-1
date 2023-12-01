From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: unbreak on darwin
Date: Fri, 01 Dec 2023 06:19:28 +0000
Message-ID: <271361.c1835532519@nixpkgs.nixlore.dev>
In-Reply-To: <271361@nixpkgs.nixlore.dev>
References: <271361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271361#issuecomment-1835532519
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to build on `aarch64-darwin`
```
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/codec.c:31:
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/codec.h:33:
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/sagittariusdefs.h:200:3: error: Failed to detect endian
# error Failed to detect endian
  ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:49:36: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
  while(pivot+1 != num && !compare(base+size*pivot,base+size*(pivot+1))){
                                   ^~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:49:52: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
  while(pivot+1 != num && !compare(base+size*pivot,base+size*(pivot+1))){
                                                   ^~~~~~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:55:18: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
  if(0 > compare(base+size*pivot,base+size*(pivot+1))){
                 ^~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:55:34: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
  if(0 > compare(base+size*pivot,base+size*(pivot+1))){
                                 ^~~~~~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:59:23: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
    while(0 < compare(base+size*pivot,base+size*first2last)
                      ^~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:59:39: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
    while(0 < compare(base+size*pivot,base+size*first2last)
                                      ^~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:63:24: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
    while(0 >= compare(base+size*pivot,base+size*last2first)
                       ^~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:63:40: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
    while(0 >= compare(base+size*pivot,base+size*last2first)
                                       ^~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:71:19: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
      memcpy(temp,base+size*first2last,size);
                  ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:33: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                              ^~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:72:14: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
      memcpy(base+size*first2last,base+size*last2first,size);
             ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:62: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                                                           ^~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_common.h:38:55: note: expanded from macro '__darwin_obsz0'
#define __darwin_obsz0(object) __builtin_object_size (object, 0)
                                                      ^~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:72:14: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'void *' [-Wint-conversion]
      memcpy(base+size*first2last,base+size*last2first,size);
             ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:27: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                        ^~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:72:35: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
      memcpy(base+size*first2last,base+size*last2first,size);
                                  ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:33: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                              ^~~~~~~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:73:14: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
      memcpy(base+size*last2first,temp,size);
             ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:62: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                                                           ^~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_common.h:38:55: note: expanded from macro '__darwin_obsz0'
#define __darwin_obsz0(object) __builtin_object_size (object, 0)
                                                      ^~~~~~
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:73:14: warning: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'void *' [-Wint-conversion]
      memcpy(base+size*last2first,temp,size);
             ^~~~~~~~~~~~~~~~~~~~
/nix/store/g1w6cr7w95mpny3pg0j4jwwlmwqbmdzm-libSystem-11.0.0/include/secure/_string.h:63:27: note: expanded from macro 'memcpy'
                __builtin___memcpy_chk (dest, __VA_ARGS__, __darwin_obsz0 (dest))
                                        ^~~~
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/port.c:32:
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/port.h:33:
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/sagittariusdefs.h:200:3: error: Failed to detect endian
# error Failed to detect endian
  ^
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/transcoder.c:32:
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/transcoder.h:33:
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/sagittariusdefs.h:200:3: error: Failed to detect endian
# error Failed to detect endian
  ^
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/error.c:32:
In file included from /tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/error.h:33:
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/src/sagittarius/private/sagittariusdefs.h:200:3: error: Failed to detect endian
# error Failed to detect endian
  ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:25: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                        ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:28: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                           ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:31: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                              ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:34: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                 ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:37: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                    ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:40: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                       ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:43: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                          ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:46: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                             ^
/tmp/nix-build-sagittarius-scheme-0.9.10.drv-0/sagittarius-0.9.10/ext/ffi/test-lib.c:205:49: warning: incompatible integer to pointer conversion initializing 'int *' with an expression of type 'int' [-Wint-conversion]
int     *pointer[10] = {1, 2, 3, 4, 5, 6, 7, 8, 9}; 
                                                ^
1 error generated.
1 error generated.
1 error generated.
make[2]: *** [build/src/CMakeFiles/sagittarius.dir/build.make:118: build/src/CMakeFiles/sagittarius.dir/error.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [build/src/CMakeFiles/sagittarius.dir/build.make:76: build/src/CMakeFiles/sagittarius.dir/codec.c.o] Error 1
make[2]: *** [build/src/CMakeFiles/sagittarius.dir/build.make:104: build/src/CMakeFiles/sagittarius.dir/transcoder.c.o] Error 1
1 error generated.
make[2]: *** [build/src/CMakeFiles/sagittarius.dir/build.make:90: build/src/CMakeFiles/sagittarius.dir/port.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:652: build/src/CMakeFiles/sagittarius.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
