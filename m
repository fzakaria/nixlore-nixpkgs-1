From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Mon, 19 May 2025 04:42:04 +0000
Message-ID: <408518.rc2094823834@nixpkgs.nixlore.dev>
In-Reply-To: <408518.rc2094646798@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev> <408518.rc2094646798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518#discussion_r2094823834
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix

> > Should `checkMeta` still work (#191124), all packages under `pkgs.ibus-engines` will fail the meta-attributes test.
>
> Could you elaborate?
>
> Given that `check-meta.nix` is [actively][1] developed and `isIbusEngine` is [mentioned][2] there, I **guess** it works as intended.

You're right. I should have checked the checkMeta source code.

> > The existence of meta.isIbusEngine is against our current policy of [white-listing meta attributes](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes).
>
> Maybe it is better to [improve][3] the documentation?

The comment about "weirder stuff not appearing in the documentation" really got me!

> To sum up, I think it is good to add some check, regardless of whether it is in the form of `meta.isIbusEngine` or not.

Maybe we could pass it as `passthru.isIbusEngine`. That would be much more sustainable.

[1]: https://github.com/NixOS/nixpkgs/commits/master/pkgs/stdenv/generic/check-meta.nix
[2]: https://github.com/NixOS/nixpkgs/blob/4efd7b2a42fd00bc0e2b47245e7f7066793b6b9f/pkgs/stdenv/generic/check-meta.nix#L413
[3]: https://github.com/NixOS/nixpkgs/blob/4efd7b2a42fd00bc0e2b47245e7f7066793b6b9f/pkgs/stdenv/generic/check-meta.nix#L401
