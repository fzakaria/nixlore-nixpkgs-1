From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reckon: add missing runtime dependency
Date: Sat, 02 Nov 2024 19:08:35 +0000
Message-ID: <353194.rc1826688571@nixpkgs.nixlore.dev>
In-Reply-To: <353194.patch.17c51d69065a@nixpkgs.nixlore.dev>
References: <353194@nixpkgs.nixlore.dev> <353194.patch.17c51d69065a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353194#discussion_r1826688571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/reckon/default.nix b/pkgs/tools/text/reckon/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    in ''
>      runHook preInstall
>      mkdir -p $out/bin
> -    makeWrapper ${env}/bin/reckon $out/bin/reckon
> +    makeWrapper ${env}/bin/reckon $out/bin/reckon  --set PATH ${lib.makeBinPath [ file ]}

We don't want to overwrite PATH but append to it. Also please add a line break with \
