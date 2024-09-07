From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 07 Sep 2024 07:57:54 +0000
Message-ID: <264126.c2335109587@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2335109587
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you testing Maxima as it is built for Sage? That is,

 `pkgs.maxima-ecl.override { lisp-compiler = pkgs.ecl.override { threadSupport = false; useBoehmgc = true; }; }`

In particular, ECL as the lisp compiler seems to always use GCC as part of the Lisp compilation process (as seen below):

```
  postInstall = ''
    sed -e 's/@[-a-zA-Z_]*@//g' -i $out/bin/ecl-config
    wrapProgram "$out/bin/ecl" --prefix PATH ':' "${
      lib.makeBinPath [
        gcc                   # for the C compiler
        gcc.bintools.bintools # for ar
      ]
    }"
  '';
```

If that's not the issue and you're not seeing the error even in this configuration, my guess would be that it is an intermittent GC problem (maybe related to https://gitlab.com/embeddable-common-lisp/ecl/-/issues/718 or https://github.com/ivmai/bdwgc/issues/569#issuecomment-1732545197, although in our case it wouldn't be happening at ECL build time.).

The reason I'm even suspecting a GC issue is that `maxima-ecl` builds fine: https://hydra.nixos.org/build/271043586
