From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] sfml: 2.5.1 -> 3.0.0
Date: Mon, 24 Mar 2025 01:41:25 +0000
Message-ID: <387764.rc2009345687@nixpkgs.nixlore.dev>
In-Reply-To: <387764.patch.8369a4ddb57e@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev> <387764.patch.8369a4ddb57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764#discussion_r2009345687
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -180,6 +180,10 @@ stdenv.mkDerivation (finalAttrs: {
>      branch = "master";
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.unix;
> +    badPlatforms = [
> +      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

ack
