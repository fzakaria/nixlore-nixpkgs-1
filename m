From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Thu, 27 Jun 2024 06:55:12 +0000
Message-ID: <307459.rc1656559395@nixpkgs.nixlore.dev>
In-Reply-To: <307459.rc1597392734@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.rc1597392734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1656559395
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/extensions/default.nix b/pkgs/servers/web-apps/freshrss/extensions/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  # overlays will be applied left to right, overrides should come after aliases.
> +  overlays = lib.optionals config.allowAliases [
> +    (_self: super: lib.recursiveUpdate super (aliases super))
> +  ];
> +
> +  toFix = lib.foldl' (lib.flip lib.extends) baseExtensions overlays;
> +in
> +lib.fix toFix

I would think it's clear that it is, I wouldn't expect it to be an extension and if you would try to include it as an extension the evaluation would probably fail since it lacks arguments to work.
