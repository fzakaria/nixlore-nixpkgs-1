From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Tue, 19 Nov 2024 21:00:32 +0000
Message-ID: <357383.rc1849050319@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849050319
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,86 @@
> [...]
> +
> +
> +def add_new_identifier(redirects: dict[str, list[str]], identifier: str, path: str) -> dict[str, list[str]]:
> +    if anchor in redirects:
> +        print("The identifier in the given element already exists.")
> +        exit(1)
> +    redirects[anchor] = [args.element]
> +    return redirects

Both of the commands are extremely basic, they do their job and that's it. What this means is that they're mostly agnostic of the semantics of a redirects file, i.e. I can run manipulations that are logically erroneous based on our rules defined within the NRD.

Now, there's a benefit in keeping these commands concise: simple code is good code. Enforcing our rules here a 2nd time would be redundant but also prone to diverging.

However, if a user runs a bad command, and deviates from what they actually wanted to do, their simplest option is to `git restore` the JSON and start over.

I don't think either of these are too big of a problem, and I personally vote for keeping this CLI simple and let the nice errors from the NRD take command. But I'm leaving this here as a call-out if someone disagrees with me; I'm happy to discuss.
