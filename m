From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-notify-send: init at unstable-2020-02-24
Date: Thu, 29 Aug 2024 13:19:50 +0000
Message-ID: <288176.rc1736196809@nixpkgs.nixlore.dev>
In-Reply-To: <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
References: <288176@nixpkgs.nixlore.dev> <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288176#discussion_r1736196809
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
> @@ -0,0 +1,39 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/emilazy/mpv-notify-send/pull/6.patch";
> +      hash = "sha256-7aXQ8qeqG4yX0Uyn09xCIESnwPZsb6Frd7C49XgbpFw=";
> +    })
> +  ];
> +
> +  passthru.extraWrapperArgs = [
> +    "--prefix" "PATH" ":" (lib.makeBinPath libnotify)

makeBinPath takes a _list_ of packages, how did this go through?
edit: fixing in #338180
