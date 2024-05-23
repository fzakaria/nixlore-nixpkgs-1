From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Thu, 23 May 2024 21:22:35 +0000
Message-ID: <310194.c2128040725@nixpkgs.nixlore.dev>
In-Reply-To: <310194@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#issuecomment-2128040725
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see. Looking at `nixos/tests/all-tests.nix` it looks like it strips `passthru` and only leaves it's value:
> 
> ```
>   discoverTests = val:
>     if isAttrs val
>     then
>       if hasAttr "test" val then callTest val
>       else mapAttrs (n: s: if n == "passthru" then s else discoverTests s) val
> ```
> 
> But in this case even that did not survive:
> 
> ```
> $ nix repl -f .
> nix-repl> lib.attrNames nixosTests.misc.lix
> [
>   "config"
>   "driver"
>   "driverInteractive"
>   "drvPath"
>   "meta"
>   "name"
>   "nodes"
>   "out"
>   "outPath"
>   "outputName"
>   "outputs"
>   "system"
>   "type"
> ]
> ```

Yeah, that's annoying… I need to modify that discovery logic to re-inject it at some other level, maybe.
