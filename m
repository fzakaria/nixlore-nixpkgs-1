From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 01:15:48 +0000
Message-ID: <365057.rc2009334363@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2001027248@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2001027248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009334363
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -430,6 +459,7 @@ let
>           else throw message)
>         true
>         (final.parsed.abi.assertions or []);
> +    assert (lib.listToAttrs (lib.map (key: lib.nameValuePair key final.${key}) (lib.attrNames toolchain))) == toolchain;


> I am mostly worried about whether `elaborate` is in the hot path of anything. I think that since these values didn’t exist before it’s okay if the error message is bad for now.

I think the people who tend to change these sorts of things are in the minority. They likely would be in a Matrix chat one of us are in anyway so clarification on the failure is possible there. We shouldn't rely on that but I don't see many people utilizing this feature until it is flushed out more.

> `assert toolchain == lib.mapAttrs (key: _: final.${key}) toolchain` seems better and surely faster, regardless.

Oh yeah, that is a better way of checking.
