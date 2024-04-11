From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.4.1 -> 1.5.2
Date: Thu, 11 Apr 2024 17:09:27 +0000
Message-ID: <303308.rc1561346386@nixpkgs.nixlore.dev>
In-Reply-To: <303308.rc1560924388@nixpkgs.nixlore.dev>
References: <303308@nixpkgs.nixlore.dev> <303308.rc1560924388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303308#discussion_r1561346386
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -107,6 +107,7 @@ stdenv.mkDerivation rec {
>      mv devilutionx.app $out/Applications
>    '' else ''
>      install -Dm755 -t $out/bin devilutionx
> +    install -Dm755 -t $out/bin devilutionx.mpq

I'm unable to test, but I don't think so. The macos dmg file from their release page includes files like `24-00.clx` manually without including the devilutionx.mpq file. Also, their [CMake/Assets.cmake](https://github.com/diasurgical/devilutionX/blob/7ea712428ebf3df5da58e107cc40e8db3825bebc/CMake/Assets.cmake#L162) demonstrates that Apple is an exception to building the MPQ.
