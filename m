From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Sun, 29 Jun 2025 14:29:00 +0000
Message-ID: <420974.rc2173778909@nixpkgs.nixlore.dev>
In-Reply-To: <420974@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2173778909
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
> @@ -49,7 +54,19 @@ let
> [...]
> +          } nixpkgsArgs)
> +          {
> +            config.permittedInsecurePackages = nixpkgsArgs.config.permittedInsecurePackages or [ ] ++ [
> +              "nix-2.3.18"
> +            ];
> +          }
> +      );
> +    };

We probably don't need to be running lib-tests in release-python.nix anyway — https://github.com/NixOS/nixpkgs/pull/421005 drops it.
