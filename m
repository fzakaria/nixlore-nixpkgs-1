From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: skip tests with transitional udev
Date: Sun, 11 May 2025 09:23:02 +0000
Message-ID: <406104.rc2083464160@nixpkgs.nixlore.dev>
In-Reply-To: <406104.patch.76693353adbd@nixpkgs.nixlore.dev>
References: <406104@nixpkgs.nixlore.dev> <406104.patch.76693353adbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406104#discussion_r2083464160
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      umockdev
>    ];
>  
> -  doCheck = withIntrospection;
> +  doCheck = withIntrospection && (lib.hasPrefix "systemd" udev.name);

Does this package actually work with any of the non-systemd udev implementations we have? I vaguely recall concluding that it didn't when I looked at this before, but it was long ago and I could be wrong.
