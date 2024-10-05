From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: refactor stripping
Date: Sat, 05 Oct 2024 01:33:13 +0000
Message-ID: <346380.c2394851464@nixpkgs.nixlore.dev>
In-Reply-To: <346380@nixpkgs.nixlore.dev>
References: <346380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346380#issuecomment-2394851464
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this a while ago: https://github.com/NixOS/nixpkgs/issues/177698
___

> 1. Add `-s` to the `ldflags` inside of buildGoModule
> 2. Don't add `-s` to the `ldflags` in case `dontStrip` is set
> 3. Throw a warning in case `-s` is set in ldflags

Agree.

> We can discuss whether we want to always set `dontStrip` on the underlying derivation (maybe to fasten up build time) or if we keep it active to prevent confusion and for mixed language derivations (I'd opt for keeping it for now).

Agree with keeping it for now.
