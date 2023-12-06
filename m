From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Wed, 06 Dec 2023 15:08:33 +0000
Message-ID: <271508.c1843078276@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1843078276
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried this and it worked:

```nix
advcpmv = (coreutils.override { singleBinary = false; }).overrideAttrs (old:
  let
    advcpmv-data = {
      pname = "advcpmv";
      patch-version = "0.9";
      coreutils-version = "9.3";
      version = "${advcpmv-data.patch-version}-${advcpmv-data.coreutils-version}";
      src = pkgs.fetchFromGitHub {
        owner = "jarun";
        repo = "advcpmv";
        rev = "a1f8b505e691737db2f7f2b96275802c45f65c59";
        hash = "sha256-IHfMu6PyGRPc87J/hbxMUdosmLq13K0oWa5fPLWKOvo=";
      };
      patch-file = advcpmv-data.src + "/advcpmv-${advcpmv-data.version}.patch";
    };
  in assert (advcpmv-data.coreutils-version == old.version); {
    inherit (advcpmv-data) pname version;

    patches = (old.patches or [ ]) ++ [
      advcpmv-data.patch-file
    ];

    configureFlags = (old.configureFlags or [ ]) ++  [
      "--program-prefix=adv"
    ];

    postInstall = (old.postInstall or [ ]) + ''
      pushd $out/bin
      ln -s advcp cpg
      ln -s advmv mvg
      popd
    '';
    meta = old.meta // {
      description = "Coreutils patched to add progress bars";
    };
  }
);
```

Now I am thinking if it's better to put this in my (future) NUR overlay or in the main Nixpkgs.
