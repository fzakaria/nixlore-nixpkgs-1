From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 20:35:12 +0000
Message-ID: <356468.rc1850949062@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850915429@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850915429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850949062
X-GitHub-Login: thiagokokada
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

Yes, definitely a good idea.
