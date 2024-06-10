From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 00:11:42 +0000
Message-ID: <318015.rc1632439271@nixpkgs.nixlore.dev>
In-Reply-To: <318015.patch.64facc446ad2@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.patch.64facc446ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632439271
X-GitHub-Login: SuperSandro2000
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

Maybe the hook should check if we have a node in PATH and if not exit with an explanation?
