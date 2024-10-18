From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Fri, 18 Oct 2024 22:51:10 +0000
Message-ID: <349444.c2423340779@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2423340779
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Yeah, seems like some change broke something within the last couple of days.

I expect this to work on the QMD snippet you posted.

```bash
let 
  pkgs = import (builtins.fetchTarball "https://github.com/nixos/nixpkgs/archive/194846768975b7ad2c4988bdb82572c00222c0d7.tar.gz") {};
in
pkgs.mkShell {
  packages = [ 
    (pkgs.quarto.override {
      extraPythonPackages = ps: [
        ps.numpy
        ps.pandas
        ps.xarray
      ];
    }) 
    pkgs.texliveFull
  ];
}
```
