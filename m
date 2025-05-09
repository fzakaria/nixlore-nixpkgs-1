From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] galene-*: init
Date: Fri, 09 May 2025 12:29:58 +0000
Message-ID: <402267.rc2081571188@nixpkgs.nixlore.dev>
In-Reply-To: <402267.rc2077073459@nixpkgs.nixlore.dev>
References: <402267@nixpkgs.nixlore.dev> <402267.rc2077073459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402267#discussion_r2081571188
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -0,0 +1,229 @@
> [...]
> +                + "-map 0:a -map 1:v " # arrange the output stream to have silent audio & looped video
> +                + "-c:a mp2 " # stream audio codec
> +                + "-c:v libx264 -pix_fmt yuv420p " # stream video codec
> +                + "-f mpegts " # stream format
> +                + "'srt://localhost:${builtins.toString galeneStreamSrtPort}' "
> +                + ">/dev/null 2>&1 &"
> +            )
> +            machine.wait_for_console_text("Setting remote session description")

https://github.com/NixOS/nixpkgs/pull/405556
