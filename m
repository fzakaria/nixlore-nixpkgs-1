From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove isNull where it decreases readability and code understanding
Date: Sun, 24 Dec 2023 18:48:36 +0000
Message-ID: <275548.rc1435867451@nixpkgs.nixlore.dev>
In-Reply-To: <275548.patch.bcd87fe503ba@nixpkgs.nixlore.dev>
References: <275548@nixpkgs.nixlore.dev> <275548.patch.bcd87fe503ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275548#discussion_r1435867451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -61,7 +61,7 @@ let
>        runHook preConfigure
>  
>        ${./mix-configure-hook.sh}
> -      ${lib.optionalString (!isNull appConfigPath)

Especially expression like this one shouldn't go through review as they complicate the code a lot.
