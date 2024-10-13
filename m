From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grub2
Date: Sun, 13 Oct 2024 14:20:13 +0000
Message-ID: <346264.c2408998684@nixpkgs.nixlore.dev>
In-Reply-To: <346264@nixpkgs.nixlore.dev>
References: <346264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2408998684
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this can't be closed yet, grub seems to download it's own gnulib instead of relying on the gnulib package.

[Grub derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/grub/default.nix)

```nix
gnulib = fetchFromSavannah {
    repo = "gnulib";
    # NOTE: keep in sync with bootstrap.conf!
    rev = "9f48fb992a3d7e96610c4ce8be969cff2d61a01b";
    hash = "sha256-mzbF66SNqcSlI+xmjpKpNMwzi13yEWoc1Fl7p4snTto=";
  };
```
