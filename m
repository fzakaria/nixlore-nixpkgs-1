From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: fix build
Date: Mon, 07 Apr 2025 16:37:16 +0000
Message-ID: <396704.rc2031618850@nixpkgs.nixlore.dev>
In-Reply-To: <396704.rc2030447904@nixpkgs.nixlore.dev>
References: <396704@nixpkgs.nixlore.dev> <396704.rc2030447904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396704#discussion_r2031618850
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
> @@ -2,27 +2,40 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    # conftest program uses main() with implicit return type
> +    autoreconfHook
> +  ];
> +
>    installPhase = ''

thank you for this advice, I'm about to fix this by simply using makeFlags.
