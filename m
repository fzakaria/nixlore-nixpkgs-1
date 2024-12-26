From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 05.01.01 -> 05.02.01
Date: Thu, 26 Dec 2024 19:35:56 +0000
Message-ID: <368389.c2563050747@nixpkgs.nixlore.dev>
In-Reply-To: <368389@nixpkgs.nixlore.dev>
References: <368389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368389#issuecomment-2563050747
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this PR locally fails for me with the error:

```
> clang: error: unsupported option '-ffat-lto-objects' for target 'arm64-apple-darwin'
```

While upstream is aware of the issue (see [this commit](https://git.skoll.ca/Skollsoft-Public/Remind/commit/ffa3b134379968ea40d3d2fea832238e7dbeff6a)), it seems the fix does not work for nixpkgs…

A workaround I can think of is:

```diff
diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 751b418c59d2..b62a18a0c5e7 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -40,6 +40,8 @@ tcl.mkTclDerivation rec {
       --replace-fail 'set Remind "remind"' "set Remind \"$out/bin/remind\"" \
       --replace-fail 'set Rem2PS "rem2ps"' "set Rem2PS \"$out/bin/rem2ps\"" \
       --replace-fail 'set Rem2PDF "rem2pdf"' "set Rem2PDF \"$out/bin/rem2pdf\""
+    substituteInPlace configure \
+      --replace-fail 'f=-ffat-lto-objects' ""
   '';
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
```

Can someone think of a more elegant way to solve this or is aware of a known underlying issue within nixpkgs?
