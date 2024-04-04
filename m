From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Thu, 04 Apr 2024 01:56:45 +0000
Message-ID: <300055.c2035994897@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2035994897
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in reply
> 
> [to above](https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034546410)
> 
> I put the following in `/etc/nixos/configuration.nix`:
> 
> ```nix
>     #initially from: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034546410
>     system.replaceRuntimeDependencies = [({
>         original = pkgs.xz;
>         replacement = pkgs.xz.overrideAttrs (finalAttrs: prevAttrs: {
>         #(rec {
>             version = "5.4.6";
>             src = pkgs.fetchurl {
>             url = with finalAttrs;
>             # The original URL has been taken down.
>             # "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.bz2";
>             "mirror://sourceforge/lzmautils/xz-5.4.6.tar.bz2";
>             sha256 = "sha256-kThRsnTo4dMXgeyUnxwj6NvPDs9uc6JDbcIXad0+b0k=";
>             };
> 
> #Can't use this due to no Makefile or something like that:                                                
> #            src = pkgs.fetchgit {
> #            url = "https://git.tukaani.org/xz.git";
> #            rev = "v${finalAttrs.version}";
> #            hash = "sha256-uMUwR1I42R4hip5bJ1KOBKLZd9bb683z7xKeyB3M1Qg=";
> #            };
>             });
>         })];
> ```
> 
> (note that I can use `${finalAttrs.version}` in the `url` instead, and/or can use `rec` instead of `finalAttrs: prevAttrs:`, it won't change anything, I just tried it with hardcoded `5.4.6` last time to be sure)
> 
> It did something for 3 minutes after `# nixos-rebuild switch` the first time I tried it, but how do I know it worked?
> 
> Thanks.

Hey using your config with flake.nix I get:

error:
       … while calling the 'head' builtin

         at /nix/store/wx38bcq0bi8xhia8yq21syxlkf65fk4j-source/lib/attrsets.nix:1541:11:

         1540|         || pred here (elemAt values 1) (head values) then
         1541|           head values
             |           ^
         1542|         else

       … while evaluating the attribute 'value'

         at /nix/store/wx38bcq0bi8xhia8yq21syxlkf65fk4j-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'builtins.storePath' is not allowed in pure evaluation mode

       at «none»:0: (source not available)

EDIT: Related to #199162 , fixed using --impure
