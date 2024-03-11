From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.96 -> 0.97
Date: Mon, 11 Mar 2024 19:12:40 +0000
Message-ID: <295048.rc1520298378@nixpkgs.nixlore.dev>
In-Reply-To: <295048.patch.4162c6799940@nixpkgs.nixlore.dev>
References: <295048@nixpkgs.nixlore.dev> <295048.patch.4162c6799940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295048#discussion_r1520298378
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -49,12 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installCheckPhase = ''
>      runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "${finalAttrs.pname} ${finalAttrs.version}"
> +    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"

Mental note: there are version test templates in ~~nixosTests~~ `testers.testVersion`.
