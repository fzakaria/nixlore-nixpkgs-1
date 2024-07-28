From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Sun, 28 Jul 2024 03:31:07 +0000
Message-ID: <330394.rc1694052458@nixpkgs.nixlore.dev>
In-Reply-To: <330394.rc1693989355@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev> <330394.rc1693989355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#discussion_r1694052458
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
> @@ -102,21 +106,29 @@ symlinkJoin {
> [...]
> -
> -          udev # oshi
> +          ## openal
> +          alsa-lib
> +          libjack2
> +          libpulseaudio
> +          pipewire
> +          portaudio

>  it increases the closure size by 90MB

This is misleading; Portaudio's *closure* size is ~90mb. According to `nix-tree /nix/store/99akjdz1gyi469ab0aqspg5j2rrh09mb-prismlauncher-8.4`, it's *added* size to this wrapper's closure is ~400kb. You can find a full explanation on how this number is determined/why it's important [here](https://github.com/utdemir/nix-tree/issues/14)

> for no added benefit

I can't really agree. There is most definitely a benefit in users having intended functionality available to them

> I agree, PipeWire, Pulse and ALSA should be all we need realistically

And while this may be true

> they can just add it using an override

I'd rather not give the few who do use JACK or Portaudio this answer in order to save ~2.4mb (libjack2's "added size" is ~2mb) in a 2.2GB closure. This is a minuscule amount compared to our 3 JREs -- or even Pipewire which adds ~270mb -- so I think it would be a bit strange to draw the line here and leave broke binaries
