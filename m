From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 22 Sep 2026 14:39:56 +0000
Message-ID: <387072.c5778502986@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-5778502986
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#565236 (comment)](https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5770843913)
>
> I would consider `.override`/`.overrideAttrs` in a nixos module to be an anti-pattern. Thoughts?

Why?

A change that makes `<pkg>.override` backward-incompatible should be included in the release note, which means that `<pkg>.override`'s stability is officially guaranteed.
I see nothing wrong using a stable interface in the NixOS modules.

Should we advise against `<pkg>.override` in a NixOS module, how should we inject the SUID/SGID wrapper to a package?
Defining a passthru function/build helper for each packages that needing SUID/SGID doesn't sound cleaner than using `<pkg>.override`.

https://github.com/NixOS/nixpkgs/blob/f6d9b4b6fc7f376e5f5ecacace951f57c155045c/nixos/modules/programs/singularity.nix#L95-L106

As for `<pkg>.overrideAttrs`, it is currently considered internal. Even though I personally hope to push changes and make it the mainstream way to configure a package, only attributes and usages explicitly documented (in Nixpkgs Reference Manual's *Packages* chapter) should be considered part of the maintained interface.
