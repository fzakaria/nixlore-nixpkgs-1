From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms: switch to buildComposerProject2; switch from --replace to --replace-fail; switch to tag
Date: Sat, 08 Feb 2025 13:33:29 +0000
Message-ID: <380332.rc1947818211@nixpkgs.nixlore.dev>
In-Reply-To: <380332.rc1947726199@nixpkgs.nixlore.dev>
References: <380332@nixpkgs.nixlore.dev> <380332.rc1947726199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380332#discussion_r1947818211
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
> @@ -68,9 +68,8 @@ phpPackage.buildComposerProject rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  installPhase = ''
> -    runHook preInstall
> -
> +  postInstall = ''
> +    chmod -R u+w $out/share

With buildComposerProject2 you get permissions denied on mv or rm as at this stage code is readonly.
