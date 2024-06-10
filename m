From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 07:30:34 +0000
Message-ID: <318015.rc1632715884@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632439271@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632439271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632715884
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-language-server/package.nix b/pkgs/by-name/vi/vim-language-server/package.nix
> @@ -25,20 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      yarnConfigHook
> +    yarnBuildHook
>      # Needed for executing package.json scripts

> Maybe the hook should check if we have a node in PATH and if not exit with an explanation?

I'm not sure about this.. Are you positive that a `node` in `$PATH` will always be required for `yarn build`?
