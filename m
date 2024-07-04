From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 04 Jul 2024 16:44:50 +0000
Message-ID: <293452.c2209337365@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-2209337365
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `finalAttrs` pattern in fact makes it easier to override `src`, as you _may_ only need to set `outputHash`:
> 
> ```nix
> packageName.overrideAttrs (oldAttrs: {
>   version = "0.1.1";
> 
>   src = oldAttrs.src.overrideAttrs {
>     outputHash = "...";
>   };
> })
> ```

:thinking: So here `oldAttrs` is actually `finalAttrs` which picks the new overridden `version`? It seems weird to me, if it's not `oldAttrs`, why does `src = finalAttrs.src.overrideAttrs ...` not causing an immediate infinite recursion? If it's actually not `oldAttrs`, we also need to update all relevant documentations.
