From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Sun, 28 Dec 2025 20:31:55 +0000
Message-ID: <409229.c3695027857@nixpkgs.nixlore.dev>
In-Reply-To: <409229@nixpkgs.nixlore.dev>
References: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229#issuecomment-3695027857
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream fix wasn't released yet. I was able to fix it in my config with this:
> 
> {
>   nixpkgs.overlays = [
>     (self: super: {
>       speechd = super.speechd.overrideAttrs (o: {
>         postPatch = o.postPatch or "" + ''
>           substituteInPlace src/modules/generic.c \
>             --replace /bin/bash ${super.runtimeShell}
>         '';
>       });
>     })
>   ];
> }

Yeah this should be good, you could also use patch files or override the commit and hash, I personally just set `services.envfs.enable = true;` since I needed that anyway for other programs.
