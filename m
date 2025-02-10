From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unionfs-fuse: 2.2 -> 3.6
Date: Mon, 10 Feb 2025 05:59:52 +0000
Message-ID: <371691.rc1948436442@nixpkgs.nixlore.dev>
In-Reply-To: <371691.rc1948092341@nixpkgs.nixlore.dev>
References: <371691@nixpkgs.nixlore.dev> <371691.rc1948092341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371691#discussion_r1948436442
X-GitHub-Login: atagen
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

Possible, but as I don't have access to a darwin machine, I'd rather someone more familiar with the platform touch it upfront.
