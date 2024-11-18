From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 18:05:29 +0000
Message-ID: <356578.rc1847038460@nixpkgs.nixlore.dev>
In-Reply-To: <356578.rc1847001606@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.rc1847001606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1847038460
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-dark-mod-unwrapped/package.nix b/pkgs/by-name/th/the-dark-mod-unwrapped/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "the-dark-mod-unwrapped";
> +  version = "2.12";
> +
> +  # We use the SVN repo as it contains built static binaries that are not
> +  # present in the Git mirror. Currently Nixpkgs only supports a limited set
> +  # of packages that can be statically linked (notably excluding ffmpeg, pulseaudio
> +  # and pipewire), so we couldn't build everything from scratch even if we want to :(

No — it specifically expects *statically-linked* libraries (.a) which Nixpkgs has a very limited support for right now: PulseAudio, Pipewire and libav are all marked broken when evaluated under `pkgsStatic`. I did manage to get some of them working including patching OpenAL, and some of them already have prebuilt statically-linked libraries, but trying to coerce FFmpeg into building statically is a rabbithole I really don't want to get down right now.

I'm open to devendoring them when we have support for static linking for all of these dependencies.
