From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Shell completions for zig compiler
Date: Thu, 18 Jan 2024 22:56:39 +0000
Message-ID: <281900.c1899350229@nixpkgs.nixlore.dev>
In-Reply-To: <281900@nixpkgs.nixlore.dev>
References: <281900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281900#issuecomment-1899350229
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to implement the zsh completions via home manager with:

```nix
{
  programs.zsh.plugins = [
    {
      name = "zig-zsh-completions-plugin";
      file = "zig-shell-completions.plugin.zsh";
      src = pkgs.fetchFromGitHub {
        owner = "ziglang";
        repo = "shell-completions";
        rev = "31d3ad12890371bf467ef7143f5c2f31cfa7b7c1";
        sha256 = "1fzl1x56b4m11wajk1az4p24312z7wlj2cqa3b519v30yz9clgr0";
      };
    }
  ];
}
```

But as I said, this might be achieved in the [zig package](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/compilers/zig/generic.nix#L64).
