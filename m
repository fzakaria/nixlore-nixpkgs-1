From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 20:33:48 +0000
Message-ID: <356468.rc1850947748@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850915429@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850915429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850947748
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -53,22 +56,55 @@ python3.pkgs.buildPythonApplication {
> [...]
> +          cd pkgs/by-name/ni/nixos-rebuild-ng/src || true
> +        '';
> +      };
> +      tests.ci =
> +        runCommand "${pname}-ci"
> +          {
> +            nativeBuildInputs = [
> +              nixos-rebuild-ng # to trigger build

You could always build both attributes at once too. (i.e. `nix build -f . nixos-rebuild-ng nixos-rebuild-ng.tests.ci` / `nix-build -A nixos-rebuild-ng -A nixos-rebuild-ng.tests.ci`)
