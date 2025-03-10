From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: 0.8.0 -> 0.9.0
Date: Mon, 10 Mar 2025 08:18:52 +0000
Message-ID: <388494.rc1986799847@nixpkgs.nixlore.dev>
In-Reply-To: <388494.patch.3ae68895339e@nixpkgs.nixlore.dev>
References: <388494@nixpkgs.nixlore.dev> <388494.patch.3ae68895339e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388494#discussion_r1986799847
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
> @@ -22,23 +22,25 @@
> [...]
> -    hash = "sha256-93X2BCn6Ih2DqYJNvYvUCYrC1E6wpCT5X8Hyux/8mno=";
> +    hash = "sha256-j0A6HlApV0l7LuB7ISHp+k/bSH5Icdv+aNQ9juCCO9I=";
>    };
>  
>    postPatch = ''
>      patchShebangs build-aux
> +    substituteInPlace src/global_config_manager.rs \
> +      --replace-fail 'expect("Could not load .flatpak-info")' "unwrap_or_else(|_| Ini::new())"

I am not entirely sure, what the current standard is, but potentially this would be better suited as a patch.
