From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: init at 134.0.6998.108
Date: Fri, 28 Mar 2025 21:25:16 +0000
Message-ID: <388315.rc2019415643@nixpkgs.nixlore.dev>
In-Reply-To: <388315.patch.29663871ffa3@nixpkgs.nixlore.dev>
References: <388315@nixpkgs.nixlore.dev> <388315.patch.29663871ffa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388315#discussion_r2019415643
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cromite/package.nix b/pkgs/by-name/cr/cromite/package.nix
> @@ -0,0 +1,266 @@
> [...]
> +      systemd
> +      util-linux
> +      vulkan-loader
> +      wayland
> +      wget
> +    ]
> +    ++ lib.optional pulseSupport libpulseaudio
> +    ++ lib.optional libvaSupport libva

```suggestion
    ++ lib.optionals pulseSupport [ libpulseaudio ]
    ++ lib.optionals libvaSupport [ libva ]
```
