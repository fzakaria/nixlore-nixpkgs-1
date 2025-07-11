From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-hero: init at 1.0.4
Date: Fri, 11 Jul 2025 18:38:13 +0000
Message-ID: <423414.rc2201516958@nixpkgs.nixlore.dev>
In-Reply-To: <423414.rc2193779854@nixpkgs.nixlore.dev>
References: <423414@nixpkgs.nixlore.dev> <423414.rc2193779854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423414#discussion_r2201516958
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf-hero/package.nix b/pkgs/by-name/cf/cf-hero/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Tool that uses multiple data sources to discover the origin IP addresses of Cloudflare-protected web applications";
> +    homepage = "https://github.com/musana/CF-Hero";
> +    changelog = "https://github.com/musana/CF-Hero/releases/tag/${finalAttrs.src.tag}";

It could happen that we have to switch to use `rev` if we need go for unstable. But in that case the changelog URL will be broken anyways as upstream doesn't have `1.0.4-unstable-20xx-xx-xx` or alike.

Sticking to `${finalAttrs.src.tag}` reduces the maintenance from my point of view. It happens more often that upstream projects start tagging the source differently (e.g., no longer use `v`) than an override is needed when we are talking about tools. In the Python ecosystem overrides are very common.
