From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway*: move to pkgs/by-name && swayfx: wrap like sway
Date: Thu, 14 Dec 2023 20:17:50 +0000
Message-ID: <273762.rc1427228824@nixpkgs.nixlore.dev>
In-Reply-To: <273762.rc1425898992@nixpkgs.nixlore.dev>
References: <273762@nixpkgs.nixlore.dev> <273762.rc1425898992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273762#discussion_r1427228824
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayfx/package.nix b/pkgs/by-name/sw/swayfx/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    isNixOS
> +    enableXWayland
> +    dbusSupport
> +    ;
> +  sway-unwrapped = swayfx-unwrapped;
> +}).overrideAttrs
> +  {
> +    name = "swayfx-${swayfx-unwrapped.version}";

The `sway` wrapper didn't have a version attribute, so I fixed it by setting the version to the `sway-unwrapped` version (which in `swayfx` gets overridden to `swayfx-unwrapped`).
