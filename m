From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 05:35:47 +0000
Message-ID: <304116.rc1565200148@nixpkgs.nixlore.dev>
In-Reply-To: <304116.rc1565125710@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.rc1565125710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1565200148
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -101,11 +101,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    owner = "blender";
> +    repo = "blender-addons";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-cFsiGpJszW2DTYKmMsgaTCV0xOYjppHQ3s3DM/Lw78s=";
> +
> +    postFetch = ''
> +      patch -p3 -d $out < ${./draco-addon.patch}
> +    '';

I added `--no-preserve=all` just to see what happens

It worked

I thought `--no-preserve=all` is default behaviour for cp?
