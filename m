From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 22 Sep 2026 16:59:55 +0000
Message-ID: <387072.c5780592059@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-5780592059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at a minimum a nixos test should be made mandatory.

Not writing a test is basically self-harm. I don't think we should allow that in any case.

> See the linked comment

I think what you listed just now is quite complete, or what is still missing? It'd be good to have the full picture.

-----

I'll go into each point. This is not meant as a refutation at all. I don't even like configurability and things should just *be* good.
Nonetheless we'll need things like `.override` and other attributes at times, or for architectural reasons, like plugin configuration.
I hope my response is useful :)


> 1. It makes the implicit assumption that the derivation being passed has an .override interface

Also true of arbitrary other attributes like `withConfig`.
Mitigations:
- docs, as you say
- two options, e.g. `package` and `basePackage`, or `finalPackage` and `basePackage`. Heavy handed but would let users set the overridable package or the end result as they please.
- put the `.override` in the default. Since `pkgs` is generally the monorepo-bundled one, this can be used for temporary stuff like the [previously linked systemd override](https://github.com/NixOS/nixpkgs/pull/565140/changes)

> 2, 3 [latent failures, cache misses]

mitigated by tests, which are important anyway

> 4. Where a nixos test is used, it can cause double the disk usage to store both variants of the derivation for the binary cache

True. This remains another reason to prefer derivation composition over overrides.
Not a problem if the package in question is already a thin wrapper.

> 5. Where the override is working around a non-nixos-specific issue, non-nixos users cannot easily benefit from the fix.

An argument for making fixes not opt-in, or giving the interface some love.
