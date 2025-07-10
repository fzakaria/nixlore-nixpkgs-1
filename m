From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Thu, 10 Jul 2025 21:56:26 +0000
Message-ID: <422909.rc2198831423@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2188736050@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2188736050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2198831423
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stalwartlabs";
> +    repo = "spam-filter";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-NhD/qUiGhgESwR2IOzAHfDATRlgWMcCktlktvVfDONk=";
> +  };
> +
> +  # TODO Potentially retrieve / pre-fetch / store `https://` resources inside the file

Sorry, overlooked this one - I've removed the comment now. I'm not sure if there is a big benefit of not automatically sourcing the spam-filter through https then as well, kinda packaging half of it through nix feels imperfect - but for now this at least restores the previous intent of the other nix package maintainers.
