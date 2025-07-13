From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-hero: init at 1.0.4
Date: Sun, 13 Jul 2025 16:49:55 +0000
Message-ID: <423414.rc2203463347@nixpkgs.nixlore.dev>
In-Reply-To: <423414.rc2193779854@nixpkgs.nixlore.dev>
References: <423414@nixpkgs.nixlore.dev> <423414.rc2193779854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423414#discussion_r2203463347
X-GitHub-Login: 0xda157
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

> Sticking to `${finalAttrs.src.tag}` reduces the maintenance from my point of view. It happens more often that upstream projects start tagging the source differently (e.g., no longer use `v`) than an override is needed when we are talking about tools. In the Python ecosystem overrides are very common.

is that not more of a reason not to use `finalAttrs.src.tag`? If src is overridden to anything without a tag it will give a relatively cryptic error.
