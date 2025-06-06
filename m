From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: fix and enable strictDeps
Date: Fri, 06 Jun 2025 06:48:24 +0000
Message-ID: <413602.rc2131613364@nixpkgs.nixlore.dev>
In-Reply-To: <413602.rc2131488092@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev> <413602.rc2131488092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602#discussion_r2131613364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
> @@ -24,11 +24,17 @@ stdenv.mkDerivation rec {
>      "--localstatedir=$out/var"
>    ];
>  
> +  nativeBuildInputs = [
> +    sqlite

Can we skip that by overriding a variable in configure?
