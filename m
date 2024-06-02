From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming a vcs/flake controlled directory doesn't correctly update the store
Date: Sun, 02 Jun 2024 22:13:21 +0000
Message-ID: <315705.c2144038075@nixpkgs.nixlore.dev>
In-Reply-To: <315705@nixpkgs.nixlore.dev>
References: <315705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315705#issuecomment-2144038075
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, quick update on this.

Turns out as expected, it was in fact user error. I had a very dirty shell script in the flake controlled devshell that gave me a quick nixos-rebuild command, it looked something like this:

```nix
pkgs.mkShell {
  packages = with pkgs; [
    writeShellScriptBin "nixos-rebuild" ''
      ${pkgs.nixos-rebuild}/bin/nixos-rebuild test --flake ${./.} --extra-opts-here
    ''
  ];
}
```

The issue? `${./.}` created a copy of my source directory in the state that was not propagating immediate changes. This means that my sources were missing files, and obviously that meant it couldn't rebuild.

Of course, this was only possible in my nasty devshell hack. Issue found and closed!
