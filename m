From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging browser extensions?
Date: Tue, 01 Jul 2025 14:52:30 +0000
Message-ID: <421408.c3024380290@nixpkgs.nixlore.dev>
In-Reply-To: <421408@nixpkgs.nixlore.dev>
References: <421408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421408#issuecomment-3024380290
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There exists a nix user repository for firefox addons: https://gitlab.com/rycee/nur-expressions/-/tree/master/pkgs/firefox-addons?ref_type=heads, that also already includes 7tv, which works with home-manager

and it works quite like you want it to be with vs-code

in flake.nix:
```nix
inputs.firefox-addons.url="gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
```
and somewhere firefox.nix (that uses the home manager module)
```nix
let
  addons = inputs.firefox-addons.packages.${pkgs.system};
in
{
    programs.firefox.profiles.<name>.extensions.packages = with addons; [
         seventv
    ];
}
```
here is an older issue that discusses adding this to nixpkgs a bit more: https://github.com/NixOS/nixpkgs/issues/105783
