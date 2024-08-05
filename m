From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vapoursynth-{eedi3,nnedi3cl,nnedi3,znedi3}: init
Date: Mon, 05 Aug 2024 09:55:26 +0000
Message-ID: <332285.rc1703864777@nixpkgs.nixlore.dev>
In-Reply-To: <332285.patch.78e61aaed0ca@nixpkgs.nixlore.dev>
References: <332285@nixpkgs.nixlore.dev> <332285.patch.78e61aaed0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332285#discussion_r1703864777
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-eedi3/package.nix b/pkgs/by-name/va/vapoursynth-eedi3/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  mesonFlags = [ (lib.mesonBool "opencl" openclSupport) ];
> +
> +  meta = {
> +    description = "Filter for VapourSynth";
> +    homepage = "https://github.com/HomeOfVapourSynthEvolution/VapourSynth-EEDI3";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    maintainers = with lib.maintainers; [ snaki ];
> +    platforms = lib.platforms.x86_64;

Looking at `meson.build`, I assumed at first that the plugin is not x86‐specific, but the code in `vectorclass` does not look like it would work on anything but x86, even if included unconditionally.
