From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages` fails to build environment
Date: Fri, 29 Dec 2023 02:05:17 +0000
Message-ID: <277410.c1871675515@nixpkgs.nixlore.dev>
In-Reply-To: <277410@nixpkgs.nixlore.dev>
References: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410#issuecomment-1871675515
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is arising from a Julia artifact in `Metal.jl` here:

https://github.com/JuliaGPU/Metal.jl/blob/73be9703eb52cf8c663cb5a62c59412cbb1f88ca/Artifacts.toml#L6

The artifact URL is given as

```
https://github.com/dougallj/applegpu/tarball/0e3a4a2d471b489026684f506c83386581ddb112
```

The Nix code we generate as part of the Julia machinery looks like this:

```nix
stdenv.mkDerivation { 
  src = fetchurl {                                                                                                                                                                      
    url = "https://github.com/dougallj/applegpu/tarball/0e3a4a2d471b489026684f506c83386581ddb112";                                                                                      
    sha256 = "473fa9146380574a781ba8a40138e3354d397364ccce5a8ec01ea31773c85595";                                                                                                        
  };
  ...
}                                                                                                                                                                                    
```

The URL seems to be valid. The problem seems to be that it doesn't end in `.tar.gz`. So the Nix derivation downloads it, but doesn't unzip or untar it, which is why we run into a problem in the `unpackPhase`.

I'm thinking we need to stick a `name` into the `fetchurl` call. I'll try this in a bit.
