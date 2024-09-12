From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 10:46:17 +0000
Message-ID: <337781.rc1756612353@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1756612353
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    udev
> +    wayland
> +    libGL
> +  ] ++ (lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.AppKit ]);
> +
> +  # copy resources into `$out` to be used during runtime
> +  # link runtime libraries
> +  fixupPhase = ''

Same suggestion as the `configurePhase`, {pre,post} hooks must be added or we can use `postFixup` instead.
