From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-notify-send: init at unstable-2020-02-24
Date: Wed, 01 May 2024 10:26:38 +0000
Message-ID: <288176.rc1586144530@nixpkgs.nixlore.dev>
In-Reply-To: <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
References: <288176@nixpkgs.nixlore.dev> <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288176#discussion_r1586144530
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
> @@ -0,0 +1,37 @@
> [...]
> +      url = "https://github.com/emilazy/mpv-notify-send/commit/948347e14890e15e89cd1e069beb1140e2d01dce.patch";
> +      hash = "sha256-7aXQ8qeqG4yX0Uyn09xCIESnwPZsb6Frd7C49XgbpFw=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace notify-send.lua \
> +      --replace "notify-send" "${libnotify}/bin/notify-send"

This is fine, but FYI an alternative can be
```nix
  passthru.extraWrapperArgs = [
    "--prefix" "PATH" ":" (lib.makeBinPath libnotify)
  ];
```
That metadata is picked up by `wrapMpv`, and makes it add the correct entries to `$PATH`

To be clear, I'm not saying you need to change this, just letting you know for future reference.
