From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sat, 29 Mar 2025 17:27:49 +0000
Message-ID: <392837.c2763834916@nixpkgs.nixlore.dev>
In-Reply-To: <392837@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#issuecomment-2763834916
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice. Anyone knows how to add a bg image here?

`$XDG_CONFIG_HOME/cosmic/com.system76.CosmicBackground/v1/all` `$XDG_CONFIG_HOME/cosmic/com.system76.CosmicBackground/v1/same-on-all` set to `true` or `$XDG_CONFIG_HOME/cosmic/com.system76.CosmicBackground/v1/output.<output>`, `$XDG_CONFIG_HOME/cosmic/com.system76.CosmicBackground/v1/same-on-all` set to `false` and  `$XDG_CONFIG_HOME/cosmic/com.system76.CosmicBackground/v1/backgrounds` set with a list with the name for each output

Here is an example config for `all` or `output.<output>` entry
```ron
(
    filter_by_theme: false,
    filter_method: Lanczos,
    output: "HDMI-A-1" // needs to be all if in all entry
    rotation_frequency: 300,
    sampling_method: Alphanumeric,
    scaling_mode: Zoom,
    source: Path(
        "/nix/store/iy6yzd8bybnf5yxad3h1md9gcyfqryd8-source/wallpapers/desktop/by-theme/catppuccin/mocha/digital-art/eclipse.png",
    ),
)
```
or just configure the wallpaper using cosmic settings
