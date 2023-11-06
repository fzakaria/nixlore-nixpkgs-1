From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive commands make4ht, tex4ebook fail to process images
Date: Mon, 06 Nov 2023 19:50:35 +0000
Message-ID: <265880.c1796228408@nixpkgs.nixlore.dev>
In-Reply-To: <265880@nixpkgs.nixlore.dev>
References: <265880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265880#issuecomment-1796228408
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I'm on the 20.05 channel. I installed with the following in my NixOS `configuration.nix`

```nix
...
environment.systemPackages = with pkgs; [
...
    ((texlive.combine {
      inherit (texlive)  # space separated list of pkgs
        scheme-medium
        a4wide
        comment
        enumitem
        fontaxes  # required by svmono
        footmisc  # required by svmono
        framed    # required by svmono
        multirow
        newtx     # required by svmono
        ntheorem  # required by svmono
        pagecolor
        pdfcolmk
        pgfplots
        standalone
        thmtools
        type1cm   # required by svmono
        xstring;  # required by svmono
      pkgFilter = pkg: lib.elem pkg.tlType [ "run" "bin" "doc" ];
    }).override (args: { ignoreCollisions = true; }))
...
];
...
```

`tidy`is not a problem, as you mentioned. It's just `rungs` that causes the problem.  The TeXLive version is `2022-final` (in nixpkgs). I see the following in the store `/nix/store/0nqcf9njvgrw2px60ixj7kld11rb1c09-texlive-20220321-source.tar.xz.drv`.
