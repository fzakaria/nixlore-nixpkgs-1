From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unionfs-fuse: 2.2 -> 3.6
Date: Wed, 12 Feb 2025 21:37:50 +0000
Message-ID: <371691.rc1953436671@nixpkgs.nixlore.dev>
In-Reply-To: <371691.rc1948092341@nixpkgs.nixlore.dev>
References: <371691@nixpkgs.nixlore.dev> <371691.rc1948092341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371691#discussion_r1953436671
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unionfs-fuse/package.nix b/pkgs/by-name/un/unionfs-fuse/package.nix
> @@ -42,16 +47,18 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace $out/sbin/mount.unionfs-fuse --replace unionfs $out/bin/unionfs
>    '';
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      broken = stdenv.hostPlatform.isDarwin;

I tried, but this is already blocked by `fuse`, which is not supported on OS-X.
