From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Mon, 27 Nov 2023 07:07:50 +0000
Message-ID: <270197.rc1405705153@nixpkgs.nixlore.dev>
In-Reply-To: <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1405705153
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pango
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  preFixup = ''

I'd rather if we built the plugins on demand, with something like `withPlugins ? false` that the user can override if they would like the plugins.
