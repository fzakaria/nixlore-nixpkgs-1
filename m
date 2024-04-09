From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Tue, 09 Apr 2024 12:43:40 +0000
Message-ID: <279011.rc1557570436@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1557570436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +        `true`, unless {option}`services.gancio.hostName`
> +         is set to localhost or use a local domain.
> +      '';
> +      description = lib.mdDoc ''
> +        Whether an ACME certificate should be used to secure
> +        connections to the server.
> +      '';
> +    };

I don't understand why we need this option in the service. We can leave it up to people to set services.nginx.virtualHosts."gancio.example.com".enableAcme = true, no?
