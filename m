From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Sat, 20 Jul 2024 07:14:20 +0000
Message-ID: <328295.rc1685293339@nixpkgs.nixlore.dev>
In-Reply-To: <328295.patch.711d9f11ce6c@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev> <328295.patch.711d9f11ce6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#discussion_r1685293339
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  # Browser tests time out with chromium and google-chrome
> +  doCheck = false;
> +
> +  env = {
> +    # TODO: do we need this?
> +    # https://github.com/vercel/turbo/blob/8de0996c8fe310ff45c4583e9629abd9455bb350/.github/workflows/turborepo-release.yml#L18
> +    RELEASE_TURBO_CLI = "true";

I believe we can remove this now as it was a remnant of the old go cli
