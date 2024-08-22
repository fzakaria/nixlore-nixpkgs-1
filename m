From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_sby:_Fix_description._Remove_duplicated_inp?= =?utf-8?q?uts._--replace-fail_instea=E2=80=A6?=
Date: Thu, 22 Aug 2024 22:57:11 +0000
Message-ID: <336519.rc1728018682@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519#discussion_r1728018682
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -39,24 +39,35 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace-fail '##yosys-program-prefix##' '"${yosys}/bin/"'
>  
>      substituteInPlace sbysrc/sby.py \
> -      --replace '/usr/bin/env python3' '${pythonEnv}/bin/python'
> +      --replace-fail '/usr/bin/env python3' '${pythonEnv}/bin/python'
>    '';
>  
>    buildPhase = "true";

```suggestion
  dontBuild = true;
```
