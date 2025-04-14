From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 5.1.1 -> 5.2.1
Date: Mon, 14 Apr 2025 23:00:30 +0000
Message-ID: <398662.rc2043112683@nixpkgs.nixlore.dev>
In-Reply-To: <398662.patch.fd75ab0135c7@nixpkgs.nixlore.dev>
References: <398662@nixpkgs.nixlore.dev> <398662.patch.fd75ab0135c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398662#discussion_r2043112683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
> @@ -40,21 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };

I prefer the unpacked syntax since it makes diff clearer when adding more passthru attributes.
