From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unionfs-fuse: 2.2 -> 3.6
Date: Sun, 09 Feb 2025 12:49:04 +0000
Message-ID: <371691.rc1948092341@nixpkgs.nixlore.dev>
In-Reply-To: <371691.patch.f835a25c46a5@nixpkgs.nixlore.dev>
References: <371691@nixpkgs.nixlore.dev> <371691.patch.f835a25c46a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371691#discussion_r1948092341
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

The changelog has this for 3.0:

> - make it compile under MacOS again

Shall we try to unbreak again?
