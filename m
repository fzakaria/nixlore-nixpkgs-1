From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Sat, 14 Sep 2024 07:38:23 +0000
Message-ID: <340297.rc1759688889@nixpkgs.nixlore.dev>
In-Reply-To: <340297.rc1759652576@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.rc1759652576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1759688889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/${meta.mainProgram}"

Substituting `stdenv.hostPlatform.rust.cargoShortTarget` you mean ?
It depends on the architecture so we cannot hardcode a string here I guess.
