From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd_fonts.symbols_only: Font is not installed
Date: Fri, 09 May 2025 08:02:20 +0000
Message-ID: <405476.c2865561514@nixpkgs.nixlore.dev>
In-Reply-To: <405476@nixpkgs.nixlore.dev>
References: <405476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405476#issuecomment-2865561514
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how you install fonts. `environment.systemPackages` just pulls a derivation into the store and makes the binaries available in `$PATH`. I suggest you read the wiki on the topic; as a quick fix, try the following:

```nix
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      nerd-fonts.symbols-only
      noto-fonts
    ];
  };
```
`enableDefaultPackages` enables the fonts listed [here](https://github.com/NixOS/nixpkgs/blob/1d3aeb5a193b9ff13f63f4d9cc169fb88129f860/nixos/modules/config/fonts/packages.nix#L44) which is a good baseline.
