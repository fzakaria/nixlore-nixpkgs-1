From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 1.29.0 -> 1.31.0
Date: Tue, 23 Jan 2024 09:33:07 +0000
Message-ID: <282456.rc1462979768@nixpkgs.nixlore.dev>
In-Reply-To: <282456.rc1462955611@nixpkgs.nixlore.dev>
References: <282456@nixpkgs.nixlore.dev> <282456.rc1462955611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282456#discussion_r1462979768
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,63 +1,114 @@
> [...]
> -                    AppKit AudioUnit CoreAudio ForceFeedback Carbon IOKit OpenGL
> -                   ]
> -                ));
> +    ++ (with python3.pkgs; [ pyyaml ])
> +    ++ lib.optionals tileMode [ libpng SDL2 SDL2_image freetype libGLU libGL ]
> +    ++ lib.optional enableSound SDL2_mixer
> +    ++ (lib.optionals stdenv.isDarwin (
> +    assert (lib.assertMsg (darwin != null) "Must have darwin frameworks available for darwin builds");

Thank you so much! I applied all of your recommendations.
