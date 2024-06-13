From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Thu, 13 Jun 2024 20:51:16 +0000
Message-ID: <307459.rc1638915400@nixpkgs.nixlore.dev>
In-Reply-To: <307459.rc1597392734@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.rc1597392734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1638915400
X-GitHub-Login: Stunkymonkey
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

so you think something like this?:
```nix
(lib.fix toFix) // {
  buildFreshRssExtension = buildFreshRssExtension;
}
```

this works fine, but for the user it is not perfectly visible that this is a function.
