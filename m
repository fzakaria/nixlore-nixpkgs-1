From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] convos: 7.02 -> 8.05
Date: Mon, 20 Nov 2023 17:23:42 +0000
Message-ID: <262104.rc1399523352@nixpkgs.nixlore.dev>
In-Reply-To: <262104.patch.073f816a7e9c@nixpkgs.nixlore.dev>
References: <262104@nixpkgs.nixlore.dev> <262104.patch.073f816a7e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262104#discussion_r1399523352
X-GitHub-Login: stigtsp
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

Is this still needed for v8.x?
