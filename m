From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Avoid remote mypy executions
Date: Tue, 24 Oct 2023 19:36:28 +0000
Message-ID: <261640.c1777905852@nixpkgs.nixlore.dev>
In-Reply-To: <261640@nixpkgs.nixlore.dev>
References: <261640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261640#issuecomment-1777905852
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should note that `*Local` also skips attempt to substitute the result (e.g. from cache.nixos.org). And that having mypy present could be considered a nontrivial cost by someone.

Isn't that what `allowSubstitutes = false;` would do, which is a completely different setting?  At least according to [the documentation]:
> - [`preferLocalBuild`](https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-preferLocalBuild)
> If this attribute is set to `true` and [distributed building is enabled](https://nixos.org/manual/nix/unstable/advanced-topics/distributed-builds), then, if possible, the derivation will be built locally instead of forwarded to a remote machine. This is appropriate for trivial builders where the cost of doing a download or remote build would exceed the cost of building locally.
>
> - [`allowSubstitutes`](https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-allowSubstitutes)
> If this attribute is set to `false`, then Nix will always build this derivation; it will not try to substitute its outputs. This is useful for very trivial derivations (such as `writeText` in Nixpkgs) that are cheaper to build than to substitute from a binary cache.
> You may disable the effects of this attibute by enabling the `always-allow-substitutes` configuration option in Nix.

@vcunat Are you positive this is preventing nix from using substitutes there?

[the documentation]: https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-preferLocalBuild
