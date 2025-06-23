From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: embed version string, modernize
Date: Mon, 23 Jun 2025 11:20:48 +0000
Message-ID: <418532.rc2161362769@nixpkgs.nixlore.dev>
In-Reply-To: <418532.rc2161223289@nixpkgs.nixlore.dev>
References: <418532@nixpkgs.nixlore.dev> <418532.rc2161223289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418532#discussion_r2161362769
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hut/package.nix b/pkgs/by-name/hu/hut/package.nix
> @@ -24,6 +24,11 @@ buildGoModule rec {
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  ldflags = [
> +    # Recommended in 0.7.0 release notes https://git.sr.ht/~xenrox/hut/refs/v0.7.0
> +    "-X main.version=v${finalAttrs.version}"

Unfortunately I can't find a command or flag to print the version, so we'd have to either spin up a http server to intercept the user agent, or just find the string in the executable
