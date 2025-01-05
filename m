From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kak-tree-sitter
Date: Sun, 05 Jan 2025 18:12:53 +0000
Message-ID: <371152.c2571708613@nixpkgs.nixlore.dev>
In-Reply-To: <371152@nixpkgs.nixlore.dev>
References: <371152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371152#issuecomment-2571708613
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Thanks for reporting! I think this is a duplicate of https://github.com/NixOS/nixpkgs/issues/369527.

Since `kak-tree-sitter-unwrapped` still works we know the issue is only in `tinycc`.
For now you can work around this issue like this:

```nix
{
  environment.systemPackages = with pkgs; [
    kak-tree-sitter-unwrapped
    gcc
  ];
}
```

As for why `nix-shell` works but your configuration does not, I assume it's because you are using some form of version pinning for you NixOs configuration (flakes, npins?), and that is not getting picked up by nix-shell. 

Right now the "correct" behavior for `nixpkgs-unstable` is getting this error.

> it seems weird that it's compiling for other architectures at all.

`tinycc` can compile to other architectures, I think that's why we see references to other architectures.
