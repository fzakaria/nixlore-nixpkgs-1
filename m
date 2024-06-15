From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Sat, 15 Jun 2024 09:10:25 +0000
Message-ID: <319628.rc1640936930@nixpkgs.nixlore.dev>
In-Reply-To: <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1640936930
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "create-dmg";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "create-dmg";
> +    repo = "create-dmg";
> +    rev = "refs/tags/${finalAttrs.version}";

The `finalAttrs` pattern is not really helpful to override `version`, because the hash is not updated at the same time. See #310373 and https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188. There is no clear path forward, yet, but using the `finalAttrs` pattern only for the `version` doesn't make much sense, imho.
