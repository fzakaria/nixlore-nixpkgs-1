From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: enable cross compilation
Date: Tue, 21 May 2024 16:40:29 +0000
Message-ID: <312282.rc1608637815@nixpkgs.nixlore.dev>
In-Reply-To: <312282.patch.b0960b5a9793@nixpkgs.nixlore.dev>
References: <312282@nixpkgs.nixlore.dev> <312282.patch.b0960b5a9793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312282#discussion_r1608637815
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -41,20 +44,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
>    dontConfigure = true;
>  
>    preBuild = ''
> -    HARECACHE="$(mktemp -d --tmpdir harecache.XXXXXXXX)"
> +    HARECACHE="$(mktemp -d)"

Any reason this particular change is included in this PR?
