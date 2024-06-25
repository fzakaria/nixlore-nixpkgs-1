From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Tue, 25 Jun 2024 09:30:53 +0000
Message-ID: <316309.rc1652356252@nixpkgs.nixlore.dev>
In-Reply-To: <316309.rc1631681894@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.rc1631681894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1652356252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    cp -a $releaseDir/gateway-cln-extension $gateway/bin/
> +
> +    cp -a $releaseDir/devimint $devimint/bin/
> +  '';
> +
> +  FEDIMINT_BUILD_FORCE_GIT_HASH = gitRev;
> +
> +  PROTOC = "${protobuf}/bin/protoc";

I don't know if there is any doc explaining cross in this detail but basically callPackage & mkDerivation together are splicing things into build, host and target architecture which might be equal or not. In this case we would get protobuf for the target arch (IIRC, basically the machine we are building the binary for to run) but we want the protoc that can run on the build machine.
