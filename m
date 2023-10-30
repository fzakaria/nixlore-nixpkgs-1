From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.inspect: deprecate isEfi
Date: Mon, 30 Oct 2023 05:25:55 +0000
Message-ID: <264297.rc1375688378@nixpkgs.nixlore.dev>
In-Reply-To: <264297.patch.3829ce4ce766@nixpkgs.nixlore.dev>
References: <264297@nixpkgs.nixlore.dev> <264297.patch.3829ce4ce766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264297#discussion_r1375688378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -114,4 +116,22 @@ rec {
> [...]
> +  # Unfortunately a strictness bug in lib.systems.equals means that
> +  # we can't lib.warn on accesses to boolean values.  If
> +  # https://github.com/NixOS/nixpkgs/pull/238331 is merged we can go
> +  # back to using Nix `==` and this warning can be enabled.
> +  #
> +  #predicates = result.predicates // {
> +  #  isEfi = argument: warnEfiDeprecated (result.predicates.isEfi argument);
> +  #};

This problem was introduced by

- https://github.com/NixOS/nixpkgs/pull/237512

After that PR, we are no longer able to deprecate boolean-valued attributes of platform objects because `lib.systems.equals` is too strict.

We could get back to using `==`, which is lazy enough to handle this correctly, by merging

- https://github.com/NixOS/nixpkgs/pull/238331
