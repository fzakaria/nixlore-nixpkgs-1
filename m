From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 08:50:16 +0000
Message-ID: <265755.rc1382949769@nixpkgs.nixlore.dev>
In-Reply-To: <265755.r1714541859@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.r1714541859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1382949769
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sway-audio-idle-inhibit/default.nix b/pkgs/tools/wayland/sway-audio-idle-inhibit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "c850bc4812216d03e05083c69aa05326a7fab9c7";
> +    sha256 = "sha256-MKzyF5xY0uJ/UWewr8VFrK0y7ekvcWpMv/u9CHG14gs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkg-config
> +    libpulseaudio wayland wayland-protocols
> +  ];

```suggestion
  nativeBuildInputs = [
    meson ninja pkg-config
  ];
  
  buildInputs = [
    libpulseaudio wayland wayland-protocols
  ];
```
Binaries from these packages aren't used in the build
