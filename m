From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 08:13:22 +0000
Message-ID: <272395.rc1427677102@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.fc2d26939d28@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.fc2d26939d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427677102
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -42,9 +29,20 @@ These checks are performed by this tool:
> [...]
> +This allows gradually phasing out deprecated patterns without breaking the base branch or having to migrate it all at once.
> +It works by not allowing new instances of the pattern to be introduced, but allowing already existing instances.
> +The existing instances are coming from `<BASE_NIXPKGS>`, which is then checked against `<NIXPKGS>` for new instances.
> +Ratchets should be removed eventually once the pattern is not used anymore.
> +
> +The current ratchets are:
> +
> +- If `pkgs.${name}` is not auto-called from `pkgs/by-name`, the `args` in its `callPackage` must not be empty,

That's hardly intelligible.

In part, due to that it's hard to observe an auto-called package, it's automatic after all. So how does a non-auto called look like?

I don't know what exactly is meant, but maybe could be:

> It is not allowed to introduce new `callPackage` calls in `top-level.nix`, if those would have empty `args`.
