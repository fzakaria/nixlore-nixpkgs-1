From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-panel-colorizer: fix presets not being listed
Date: Tue, 26 Aug 2025 23:52:24 +0000
Message-ID: <383192.rc2302413075@nixpkgs.nixlore.dev>
In-Reply-To: <383192.rc2302386274@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev> <383192.rc2302386274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192#discussion_r2302413075
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [ kdePackages.plasma-desktop ];
> -
> +  propagatedUserEnvPkgs = [ glib ];

Because it is not used by a binary, it is used by the plasma widget itself. Not sure whether it is possible to wrap a plasma widget or not
