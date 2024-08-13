From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Tue, 13 Aug 2024 08:03:14 +0000
Message-ID: <277531.rc1714853482@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1656542562@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1656542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1714853482
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Allow using ranger out of the box without any configuration.
> +    substituteInPlace src/core/config.c \
> +      --replace-fail '"/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"' '"${placeholder "out"}/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"'
> +

I'm don't think that this fork would be able to reduce the needed patches, as it did not include fixes for any of them (listing the patches in the order of the `package.nix`):
- Kitty [is](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser/blob/a3736ca9b3e9c5b19afabfc99f81fbde70a7e066/contrib/ranger-wrapper.sh#L28) still [hardcoded](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser/blob/a3736ca9b3e9c5b19afabfc99f81fbde70a7e066/contrib/fzf-wrapper.sh#L28) (actually more so than in the original repo, as one of the `$TERMCMD` defaults was removed)
-  Ranger is also still [hardcoded](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser/blob/a3736ca9b3e9c5b19afabfc99f81fbde70a7e066/contrib/ranger-wrapper.sh#L27)
- The default ranger wrapper script's path is also still [hardcoded](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser/blob/a3736ca9b3e9c5b19afabfc99f81fbde70a7e066/src/core/config.c#L11)
- And the char to int conversion was [not fixed](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser/blob/a3736ca9b3e9c5b19afabfc99f81fbde70a7e066/src/filechooser/filechooser.c#L52)

Additionally, issues seem to be disabled in this repo, so notifying them about these things would be difficult.

@hakan-demirli Feel free to create a nix-specific fork, as 3/4 patches are also nix specific, making such a fork really useful!
