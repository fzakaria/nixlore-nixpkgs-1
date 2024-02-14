From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libgit2
Date: Wed, 14 Feb 2024 20:39:40 +0000
Message-ID: <288064.c1944555269@nixpkgs.nixlore.dev>
In-Reply-To: <288064@nixpkgs.nixlore.dev>
References: <288064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288064#issuecomment-1944555269
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [happens](https://github.com/libgit2/libgit2/issues/5436) due to the usage of system level http-parser instead of the bundled http-parser which handles [these](https://github.com/libgit2/libgit2/pull/5108).

An easy fix that works:
```patch
diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
index 957a146ce2a0..3b05caf7fa90 100644
--- a/pkgs/development/libraries/libgit2/default.nix
+++ b/pkgs/development/libraries/libgit2/default.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
   };

   cmakeFlags = [
-    "-DUSE_HTTP_PARSER=system"
     "-DUSE_SSH=ON"
     "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
   ] ++ lib.optionals stdenv.hostPlatform.isWindows [
```

However, I am not sure what the other implications are when using the bundled version versus the system-wide version which was introduced [here](https://github.com/NixOS/nixpkgs/commit/6733ecede5e86371e931f43115dd16598785a87f).
