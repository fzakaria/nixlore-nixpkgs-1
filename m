From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nominatim-ui: rewrite packaging to add missing files and add custom config support
Date: Fri, 04 Jul 2025 14:45:47 +0000
Message-ID: <421464.rc2185556674@nixpkgs.nixlore.dev>
In-Reply-To: <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev> <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464#discussion_r2185556674
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -2,8 +2,30 @@
> [...]
> +let
> +  configFile =
> +    if customConfig != null then
> +      writeText "config.theme.js" customConfig
> +    else
> +      writeText "config.theme.js" ''
> +        // Default configuration
> +        Nominatim_Config.Nominatim_API_Endpoint='https://localhost/';

Would it be better to make this a HTTP URL, to avoid dealing with certificates, and link to 127.0.0.1 instead of localhost to avoid having to deal with name resolution?
