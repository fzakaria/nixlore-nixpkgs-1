From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: just: enable completions for other shell types
Date: Sat, 05 Apr 2025 20:20:07 +0000
Message-ID: <396359.c2781080917@nixpkgs.nixlore.dev>
In-Reply-To: <396359@nixpkgs.nixlore.dev>
References: <396359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396359#issuecomment-2781080917
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does nushell have a location to auto import completions from?
Or do external/custom completions have to be manually imported?

https://github.com/nushell/nu_scripts/tree/main/custom-completions

AFAICT nushell and elvish need external completions to be manually imported and there's no convention for where to keep them.

For a stopgap fix if you want everything in nix for your nixos/home-manager config could be something like:

```nix
let
  justNushellComp = runCommandLocal "install-shell-files--install-completion-cmd"
  {
    nativeBuildInputs = [ just ];
  }
  ''
    just --completions nushell > $out
  '';
in
{
  blah.nushell.whatever = ''
    use ${justNushellComp}
  '';
}
```
