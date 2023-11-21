From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] convos: 7.02 -> 8.05
Date: Tue, 21 Nov 2023 14:17:34 +0000
Message-ID: <262104.rc1400670911@nixpkgs.nixlore.dev>
In-Reply-To: <262104.rc1399523352@nixpkgs.nixlore.dev>
References: <262104@nixpkgs.nixlore.dev> <262104.rc1399523352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262104#discussion_r1400670911
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
> @@ -67,16 +69,24 @@ perlPackages.buildPerlPackage rec {
> [...]
>  
> +  # (temp) bump the version - see https://github.com/convos-chat/convos/issues/858
> +  preInstall = ''
> +    substituteInPlace lib/Convos.pm \
> +      --replace '7.15' '7.16'
> +    substituteInPlace script/convos \
> +      --replace '7.15' '7.16'
> +  '';

Yeah this can be dropped, thanks for reminding me! 👍
