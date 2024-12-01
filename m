From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.15 -> 0.1.17
Date: Sun, 01 Dec 2024 04:42:35 +0000
Message-ID: <360344.rc1864732970@nixpkgs.nixlore.dev>
In-Reply-To: <360344.rc1864714679@nixpkgs.nixlore.dev>
References: <360344@nixpkgs.nixlore.dev> <360344.rc1864714679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360344#discussion_r1864732970
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -14,11 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    version = manifest.version;
>  
> -  src =
> -    let
> -      system = stdenv.hostPlatform.system;
> -    in
> -    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
> +  src = fetchurl (manifest.assets.${stdenv.hostPlatform.system});

I understand your point. Defensive programming is never a bad thing. For me, it's just something that can be done or not.
As for starpls or similar packages, I doubt how many people will actually do it. Also, since they’ve chosen to do so, they naturally understand the risks involved.
However, if you insist, I don't think there's any problem restoring it.
