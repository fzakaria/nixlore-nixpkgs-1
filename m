From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 31 Jul 2025 22:23:53 +0000
Message-ID: <387158.rc2246500723@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2246452451@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2246452451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2246500723
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -2,38 +2,206 @@
> [...]
> +    pkgs.rubberband # 1.8.2 - https://breakfastquay.com/files/releases
> +    pkgs.speex # 1.2.1 - https://ftp.osuosl.org/pub/xiph/releases/speex
> +    pkgs.wavpack # 5.7.0 -https://www.wavpack.com/
> +  ];
> +  # TODO: Conditionally include per platform/system deps.
> +  # ++ (lib.optional stdenv.hostPlatform.isDarwin pkgs.wavpack)
> +  # ++ (lib.optional stdenv.hostPlatform.isDarwin pkgs.wavpack);
> +in

Fair point - thanks for the review/feedback.

Probably a leftover from when it was WIP, to simplify changes I used a variable - I'll refactor.

I'm not sure if it would effect overrides, the refactor will remove that concern though. :+1:
