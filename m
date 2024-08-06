From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 14:46:15 +0000
Message-ID: <332733.rc1705674089@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1705674089
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -34,16 +36,23 @@ stdenv.mkDerivation rec {
>      cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
>      makeWrapper ${electron}/bin/electron $out/bin/bilibili \
>        --argv0 "bilibili" \
> -      --add-flags "$out/opt/app.asar"
> +      --add-flags "$out/opt/app.asar" \
> +      --add-flags "${commandLineArgs}"

```suggestion
      --add-flags ${lib.escapeShellArg commandLineArgs}
```
