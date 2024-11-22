From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 15:27:46 +0000
Message-ID: <357717.rc1854113544@nixpkgs.nixlore.dev>
In-Reply-To: <357717.rc1854057097@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.rc1854057097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1854113544
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -114,6 +132,20 @@ in
> [...]
> +      example = "radeonsi";
> +      description = ''
> +        VA-API driver to use for video acceleration. Use together with `settings.ffmpeg.hwaccel_args`.
> +
> +        - https://docs.frigate.video/configuration/hardware_acceleration
> +        - https://docs.frigate.video/configuration/ffmpeg_presets#hwaccel-presets
> +
> +        Requires a VA-API driver to be installed through `hardware.graphics.extraPackages`.

I also just confirmed that it renders fine in `man configuration.nix` too.

s.n.o currently just strips the admonition text but keeps the content as if it was regular content. See i.e. https://search.nixos.org/options?channel=unstable&show=security.dhparams.params&from=0&size=50&sort=relevance&type=packages&query=security.dhparams.params where the last 3 paragraphs are note, warning and note.

Once it gets proper support, it should simply "just work".
