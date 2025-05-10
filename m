From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 17:30:35 +0000
Message-ID: <405551.rc2083253327@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.adc5397870be@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.adc5397870be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083253327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -898,6 +898,9 @@ stdenv.mkDerivation (finalAttrs: {
>        kbd
>        ;
>  
> +    # Indicate that this is not transitional package.
> +    features.withSystemd = true;

I've thought about adding this before — it would be useful for packages that only work with the specific udev implementation in systemd.  I have no idea what the comment here is trying to say though.
