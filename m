From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Fri, 30 May 2025 11:46:25 +0000
Message-ID: <384691.rc2115781538@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2115781538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -97,58 +109,94 @@ let
> [...]
>          ++ lib.optional jackSupport libjack2
>          ++ lib.optional speechdSupport speechd-minimal
>          ++ lib.optional pulseSupport libpulseaudio
> -        ++ lib.optional pipewireSupport pipewire;
> +        ++ lib.optional pipewireSupport pipewire
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +          xar
> +          makeWrapper

makeWrapper usually goes in nativeBuildInputs
