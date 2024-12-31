From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Tue, 31 Dec 2024 21:41:24 +0000
Message-ID: <368994.c2566722633@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2566722633
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> But I don't quite understand nix lang well enough to combine the two (have tried various things like `nixpkgs.overlays = [ (final: prev: {prev.breakpad.override { stdenv = pkgs.gcc13Stdenv; }}) ];`)

I'm not using nixos but perhaps:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      breakpad = prev.breakpad.overrideAttrs (old: { 
        patches = old.patches or [ ] ++ [ 
          (final.fetchpatch { 
            url = "https://github.com/google/breakpad/commit/898a997855168c0e6a689072fefba89246271a5d.patch";
            hash = "sha256-OxodMx7XfKiD9j6b8oFvloslYagSSpQn7BPdpMVOoDY=";
          })
        ];
      });
    })
  ];
```

or

```nix
  nixpkgs.overlays = [
    (final: prev: {
      breakpad = prev.breakpad.override { stdenv = final.gcc13Stdenv; };
    })
  ];
```
