From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: package build-time tools separately
Date: Mon, 19 May 2025 19:46:41 +0000
Message-ID: <404040.c2892107025@nixpkgs.nixlore.dev>
In-Reply-To: <404040@nixpkgs.nixlore.dev>
References: <404040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404040#issuecomment-2892107025
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. this PR doesn't cross compile from x86_64 -> aarch64  (`nix-build -A pkgsCross.aarch64-multiplatform.kodi`), although it comes close after rebasing against current master.

These aren't the only changes that were needed for me to successfully cross-compile kodi. https://github.com/NixOS/nixpkgs/pull/403807 is needed, as well as overriding the ffmpeg used by kodi like so:
```nix
final: prev: {
  kodi = ffmpeg = prev.ffmpeg_6.override { withSdl2 = false; }
}
```

Not saying that's the right way to solve the issue, but given the failure to cross-compile kodi at that point is in one of its dependencies, I'll leave solving that to another PR.

>     2. kodi ships the TexturePacker at `$out/bin/TexturePacker`. it might be simpler to make use of that, and when cross compiling just specify `-DWITH_TEXTUREPACKER=${buildPackages.kodi}/bin/TexturePacker` instead of creating a new derivation to build just it. same with JsonSchemaBuilder, though you may have to add `install -Dm755 build/bin/JsonSchemaBuilder $out/bin/JsonSchemaBuilder` in postInstall to make that accessible.
> 
> 
> `mesa` provides a slightly more detailed [example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/default.nix#L353) of how to do this kind of thing, with its `cross_tools` output.

I see that would be a viable route as well, though maybe more expensive, as we don't need to build the entirety of kodi just to use two small build-time utilities. Thoughts?
