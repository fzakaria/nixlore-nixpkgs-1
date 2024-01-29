From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:01:36 +0000
Message-ID: <283768.rc1469561126@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469561126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker/package.nix b/pkgs/by-name/ne/netmaker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ lib.optional (!withServer && withCLI) "nmctl"
> +    ++ lib.optional isPro "pro"
> +  );
> +
> +  version = "unstable-2024-01-26";
> +
> +  # TODO: switch to upstream after https://github.com/gravitl/netmaker/pull/2785
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=fix-sso" ]; };

passthru should be before meta
