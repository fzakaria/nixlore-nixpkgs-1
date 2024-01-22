From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 22 Jan 2024 04:53:20 +0000
Message-ID: <280826.c1903249861@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1903249861
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a regression in [9ac6715](https://github.com/NixOS/nixpkgs/commit/9ac6715549ce35ce0170a4dbf9965e477f5878b4) (#272529) - `makeFlags` is implying to me that polkit actions get included in the `out` output, however:

I think you have found the right culprit that caused the issue, but I suppose the issue has more to do with the [pcscd module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/hardware/pcscd.nix) itself, where it only includes `pcscliteWithPolkit` if `config.security.polkit.enable = true`.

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

This has been rectified in #281421 from what it seems.

For now the proper solution seems to enabling polkit with `security.polkit.enable = true`.
