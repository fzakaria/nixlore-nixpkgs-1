From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Sun, 29 Jun 2025 14:28:23 +0000
Message-ID: <420974.rc2173778773@nixpkgs.nixlore.dev>
In-Reply-To: <420974.rc2173778613@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.rc2173778613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2173778773
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -22,6 +22,14 @@ let
> [...]
> +  pkgs_nix_2_3 = import nixpkgs' {
> +    inherit system;
> +    config = {
> +      permittedInsecurePackages = [ "nix-2.3.18" ];
> +    };
> +    overlays = [ ];
> +  };
> +

@emilazy suggested on Matrix that it would be good to limit the impact of the `permittedInsecurePackages` override to just the places we intended.  If you disagree I'll move it into pkgs.
