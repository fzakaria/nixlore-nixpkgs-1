From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 22:47:04 +0000
Message-ID: <280826.c1892842589@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1892842589
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a regression in [9ac6715](https://github.com/NixOS/nixpkgs/commit/9ac6715549ce35ce0170a4dbf9965e477f5878b4) (#272529) - `makeFlags` is implying to me that polkit actions get included in the `out` output, however:
> 
> ```
> nix-repl> :p pkgs.pcscliteWithPolkit.meta.outputsToInstall
> [ "bin" "man" ]
> ```
> 
> `out` isn't included, which explains why adding `pcscliteWithPolkit.out` to `environment.systemPackages` fixes the issue.
> 
> Solution ideas:
> 
>     * Add `out` to `meta.outputsToInstall`. Not sure about this one? `out` seems to also contain some libraries that probably don't need to be installed.
> 
>     * Install polkit actions to `bin` instead of `out`. IMO this one makes the most sense, especially as it seems to have been the previous behaviour before this change.

I also think the `bin` location should be fine, the `systemd` files are also there.
