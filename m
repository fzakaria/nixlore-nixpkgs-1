From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 11:56:53 +0000
Message-ID: <318552.rc1652667973@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2138445071@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2138445071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1652667973
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/3.x.nix b/pkgs/by-name/do/doomsday-engine/3.x.nix
> @@ -0,0 +1,66 @@
> [...]
> +        paths = [
> +          (glbinding.overrideAttrs (prev: {
> +            version = "2.1.4";
> +            src = fetchFromGitHub {
> +              inherit (prev.src) owner repo;
> +              rev = "v2.1.4";
> +              hash = "sha256-n/7xJpYgjW3iwjlh7aMrHSvF9umUYSszP6x/HMUdLPo=";
> +            };

could also use `rec` here but we all know that debate by now
```suggestion
          (glbinding.overrideAttrs (final: prev: {
            version = "2.1.4";
            src = fetchFromGitHub {
              inherit (prev.src) owner repo;
              rev = "v${final.version}";
              hash = "sha256-n/7xJpYgjW3iwjlh7aMrHSvF9umUYSszP6x/HMUdLPo=";
            };
```
