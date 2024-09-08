From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sun, 08 Sep 2024 12:30:30 +0000
Message-ID: <317858.c2336668494@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2336668494
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I wonder how many conditionals from the irregular release cycle era are even still around?

The oldest in current nixpkgs seems to be "17.09", but the validation doesn't prevent you from comparing against invalid/irregular versions, it just prevents you from setting one as your `stateVersion`.
As @jopejoe1 found, NixOS infra is still using [`stateVersion = "14.12";`](https://github.com/NixOS/infra/blob/c8b2e1baf8a562bef4e103ba33ad28c5226e774b/build/haumea/default.nix#L52), and given the hassle and risk in upgrading `stateVersion`, it's not reasonable to ask anyone to upgrade just to make the check more readable.

> I was thinking we could maybe have a list of past releases in a central place.

An exhaustive list in a central place seems useful at first, and I definitely wanted one while making this change (I referred to https://channels.nixos.org/ instead), but I can't come up with many usecases (post-validation) where it helps a lot:

- while writing a conditional that includes `stateVersion` in some way
  - but for those you usually only need the current or previous release version. 
- maybe checking that an old conditional you found was ever valid

I don't want to unnecessarily add to the manual release steps, but if you and others think that the exhaustive list would be worth it, I'll rewrite it with a simple list.
