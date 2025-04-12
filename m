From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: substitute fallback background path
Date: Sat, 12 Apr 2025 02:46:43 +0000
Message-ID: <397972.rc2040518038@nixpkgs.nixlore.dev>
In-Reply-To: <397972.patch.0078aa715499@nixpkgs.nixlore.dev>
References: <397972@nixpkgs.nixlore.dev> <397972.patch.0078aa715499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397972#discussion_r2040518038
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
> @@ -59,8 +60,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # Orion Nebula image is widely used in the Rust-based COSMIC DE's
> +    # marketing materials. Another reason to use the Orion Nebula image
> +    # is that it's actually the default wallpaper as configured by the
> +    # `cosmic-bg` package's configuration in upstream [1] [2].
> +    #
> +    # [1]: https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/config/src/lib.rs#L142
> +    # [2]: https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/data/v1/all#L3
> +    substituteInPlace src/screenshot.rs src/widget/screenshot.rs \

Whoops, somehow missed that the path was patched.
