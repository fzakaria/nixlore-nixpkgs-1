From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.5.0 -> 3.3.1
Date: Sat, 26 Apr 2025 23:44:03 +0000
Message-ID: <387720.c2832788634@nixpkgs.nixlore.dev>
In-Reply-To: <387720@nixpkgs.nixlore.dev>
References: <387720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387720#issuecomment-2832788634
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error when building this:

```
/build/source/models/streamsmodel.cpp: In function 'QStringList fixGenres(const QString&)':
/build/source/models/streamsmodel.cpp:1257:58: error: variable 'const QRegularExpression brokenXML' has initializer but incomplete type
 1257 |                 static const QRegularExpression brokenXML("^#x[0-9a-f][0-9a-f]");
      |                                                          ^
/build/source/models/streamsmodel.cpp:1263:55: error: variable 'const QRegularExpression decade' has initializer but incomplete type
 1263 |                 static const QRegularExpression decade("^[0-9]0$");
      |                                                       ^
[ 77%] Building CXX object CMakeFiles/cantata.dir/mpd-interface/mpdconnection.cpp.o
make[2]: *** [CMakeFiles/cantata.dir/build.make:1635: CMakeFiles/cantata.dir/models/streamsmodel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/cantata.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

I *think* it's because of a missing header in that errornous file, I fixed it by just using the newest version 3.3.1, which includes this header:

```diff
diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index ac6f69ce9aff..db7fa65c00d3 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -162,13 +162,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cantata";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "nullobsi";
     repo = "cantata";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dx0XkMUrxg3+c3fxhXjYK36x5M8xbX+IyVAalvib2iY=";
+    hash = "sha256-4lkfY+87lEE2A863JogG5PtO5SyGn7Hb8shQljSqq3Q=";
   };
 
   patches = [
```
