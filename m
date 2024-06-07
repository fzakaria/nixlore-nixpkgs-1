From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantata: 2.5.0 -> 3.2.0
Date: Fri, 07 Jun 2024 09:33:49 +0000
Message-ID: <317834.c2154466575@nixpkgs.nixlore.dev>
In-Reply-To: <317834@nixpkgs.nixlore.dev>
References: <317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317834#issuecomment-2154466575
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added taglib2. It's just a slight modification taglib's default.nix only changing the version number & hash and adding utf8cpp buildInput:

```
$ diff -u pkgs/development/libraries/taglib/default.nix pkgs/development/libraries/taglib2/default.nix
--- pkgs/development/libraries/taglib/default.nix       2024-05-08 02:28:50.857004855 +0300
+++ pkgs/development/libraries/taglib2/default.nix      2024-06-07 12:22:03.017977473 +0300
@@ -4,22 +4,23 @@
 , cmake
 , zlib
 , testers
+, utf8cpp
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "taglib";
-  version = "1.13.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "taglib";
     repo = "taglib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QX0EpHGT36UsgIfRf5iALnwxe0jjLpZvCTbk8vSMFF4=";
+    sha256 = "sha256-zoZir1TtYtEEZBudlGRLYPFIFJl5oad4+l64lytJ+bc=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib utf8cpp ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON" 
```

The original taglib wasn't replaced since some APIs were deprecated with the new major version: https://github.com/taglib/taglib/blob/master/CHANGELOG.md
