From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Tue, 23 Jan 2024 15:44:48 +0000
Message-ID: <281858.rc1463493322@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1462147185@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1462147185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1463493322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -166,7 +169,74 @@ let
> [...]
> +        let
> +          cryptographySrc = fetchPypi {
> +            inherit (old) pname;
> +            version = cryptographyOverrideVersion;
> +            hash = "sha256-KAPy+LHpX2FEGZJsfm9V2CivxhTKXtYVQ4d65mjMNHI=";
> +          };
> +        in
> +        {

I see, you added `rec`. That works, `.drv` is unchanged. I was scared first to add the `rec` here because if forgotten, it will take `ceph`'s `src`, but I guess one will notice that rather quickly.
