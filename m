From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: recognize `Alt-Left`/`Alt-Right` on more platforms
Date: Tue, 25 Mar 2025 22:34:16 +0000
Message-ID: <391426.c2752696618@nixpkgs.nixlore.dev>
In-Reply-To: <391426@nixpkgs.nixlore.dev>
References: <391426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391426#issuecomment-2752696618
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can just upgrade the lix-module to 2.92.0-2 and you do not need to apply any overlay now.
>
> `lix-project/nixos-module/archive/2.92.0-2` seems to be broken now for `nixosModules.lixFromNixpkgs`.
>
> I get the following error on evalutaion
>
> ```
> error:
>        … while evaluating an expression to select 'drvPath' on it
>          at «internal»:1:552:
>        … while calling the 'derivationStrict' builtin
>          at «internal»:1:208:
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: function 'anonymous lambda' called with unexpected argument 'editline-lix'
>        at /nix/store/sr3gj4wcx3kwy0q5gcxl49ja733bqm7b-source/pkgs/tools/package-management/lix/common.nix:19:1:
>            18| assert (hash == null) -> (src != null);
>            19| {
>              | ^
>            20|   stdenv,
> ```
>
> I don't really use that output so not sure whether it was broken before already or not.
>
> thank you btw for reacting so quickly <3 hope this is not causing any stress and u get enough sleep

Thank you for the report: https://git.lix.systems/lix-project/nixos-module/pulls/60 — the fix is out there. I will tag a 2.92.0-3 ASAP :-).
