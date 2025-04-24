From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Thu, 24 Apr 2025 14:04:21 +0000
Message-ID: <400351.c2827749881@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827749881
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I tried it. I need:
> 
>     * `pkgsBolt`: `nix-build --arg crossSystem '{ system="x86_64-linux"; useBolt=true; }' -A hello`
> 
>     * `pkgsLLVM`: `nix-build --arg crossSystem '{ system="x86_64-linux"; useLLVM=true; linker="lld"; }' -A hello`
> 
> 
> Really annoying that I have to pass my own system as well. Doing `nix-build -A pkgsBolt.hello`... is so much easier.

I feel like this kinda answers itself. Plus, once #365057 is merged and we stop supporting `useLLVM` it'll be even more complicated since you will have to supply each attribute specifically.

> Maybe we can introduce some kind of attribute-based-config system for CLI UX?

I agree but I think we should stick to the variants approach until we're able to design a better system. It'll also likely be some amount of time we want both for compatibility.
