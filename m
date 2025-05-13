From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Tue, 13 May 2025 23:42:40 +0000
Message-ID: <406685.rc2087776106@nixpkgs.nixlore.dev>
In-Reply-To: <406685.patch.31eef1e9520b@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev> <406685.patch.31eef1e9520b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#discussion_r2087776106
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/modules/default.nix b/pkgs/by-name/tr/treefmt/modules/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    };
> +  };
> +
> +  config = {
> +    result =
> +      pkgs.runCommand config.name
> +        {
> +          nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

For my own learning: when do we use `makeWrapper` vs `makeBinaryWrapper`?
