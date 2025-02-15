From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: migrate to by-name, modernize, adopt
Date: Sat, 15 Feb 2025 00:47:37 +0000
Message-ID: <382117.rc1956957953@nixpkgs.nixlore.dev>
In-Reply-To: <382117.patch.45546084f346@nixpkgs.nixlore.dev>
References: <382117@nixpkgs.nixlore.dev> <382117.patch.45546084f346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382117#discussion_r1956957953
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';
> +
> +  pythonImportsCheck = [ "proselint" ];
> +
> +  meta = with lib; {

please remove with lib; as it increases eval times.
