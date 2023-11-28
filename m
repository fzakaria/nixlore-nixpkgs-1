From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Tue, 28 Nov 2023 03:34:57 +0000
Message-ID: <270197.rc1407041940@nixpkgs.nixlore.dev>
In-Reply-To: <270197.rc1405705153@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.rc1405705153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1407041940
X-GitHub-Login: eclairevoyant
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

It seems that building without plugins breaks the program, unfortunately
