From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoenv: init at 0-unstable-2024-10-16
Date: Wed, 18 Dec 2024 18:40:51 +0000
Message-ID: <349058.rc1890682863@nixpkgs.nixlore.dev>
In-Reply-To: <349058.rc1890561074@nixpkgs.nixlore.dev>
References: <349058@nixpkgs.nixlore.dev> <349058.rc1890561074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349058#discussion_r1890682863
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoenv/package.nix b/pkgs/by-name/au/autoenv/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Per-directory shell environments sourced from .env file";
> +    homepage = "https://github.com/hyperupcall/autoenv";
> +    license = lib.licenses.mit;
> +    mainProgram = "autoenv";

Oh right. Doesn't really make sense to execute the activation script like that. In that case you can just omit mainProgram from meta.
