From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_mpv:_clean=E2=80=90ups_and_Darwin_improvement?= =?utf-8?q?s?=
Date: Thu, 24 Oct 2024 09:47:31 +0000
Message-ID: <350674.rc1814656657@nixpkgs.nixlore.dev>
In-Reply-To: <350674.rc1814547989@nixpkgs.nixlore.dev>
References: <350674@nixpkgs.nixlore.dev> <350674.rc1814547989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350674#discussion_r1814656657
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -81,59 +72,28 @@
> [...]
>    jackaudioSupport ? false,
>    javascriptSupport ? true,
> -  libpngSupport ? true,
>    openalSupport ? true,
> -  pipewireSupport ? stdenv.hostPlatform.isLinux,
> -  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
> +  pipewireSupport ? !stdenv.hostPlatform.isDarwin,
> +  pulseSupport ? config.pulseaudio or (!stdenv.hostPlatform.isDarwin),

Yeah I’m not attached to it myself – personally I’d rather drop the vast majority of these flags entirely, I hate combinatorial explosions of build conditionals – but I focused just on avoiding Linux bias and dropping flags that were somewhere between broken and useless for now.
