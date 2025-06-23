From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: embed version string, modernize
Date: Mon, 23 Jun 2025 10:06:50 +0000
Message-ID: <418532.rc2161223289@nixpkgs.nixlore.dev>
In-Reply-To: <418532.patch.471a8bdcc216@nixpkgs.nixlore.dev>
References: <418532@nixpkgs.nixlore.dev> <418532.patch.471a8bdcc216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418532#discussion_r2161223289
X-GitHub-Login: Aleksanaa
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

Would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook to catch overriding failures
