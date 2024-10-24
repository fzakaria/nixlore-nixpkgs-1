From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_mpv:_clean=E2=80=90ups_and_Darwin_improvement?= =?utf-8?q?s?=
Date: Thu, 24 Oct 2024 11:09:14 +0000
Message-ID: <350674.rc1814771167@nixpkgs.nixlore.dev>
In-Reply-To: <350674.rc1814547989@nixpkgs.nixlore.dev>
References: <350674@nixpkgs.nixlore.dev> <350674.rc1814547989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350674#discussion_r1814771167
X-GitHub-Login: fpletz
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

I agree with you both. Let's just keep it for now. Using the flag probably breaks stuff in other places anyway. :sweat_smile:
