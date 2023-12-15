From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 16:30:11 +0000
Message-ID: <272395.rc1428178648@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427677102@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427677102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1428178648
X-GitHub-Login: infinisil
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

While it's not strictly necessary for users to understand these checks (that's what CI is for!), it's still good for future developers. Pushed https://github.com/NixOS/nixpkgs/pull/272395/commits/fc2d26939d2839d65553e8ca605f2440a45fc387 to improve this!
