From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 2021.11.30 -> 0.44, run tests, rename from symbiyosys
Date: Thu, 22 Aug 2024 09:49:40 +0000
Message-ID: <335464.rc1726733977@nixpkgs.nixlore.dev>
In-Reply-To: <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
References: <335464@nixpkgs.nixlore.dev> <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335464#discussion_r1726733977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --replace ', "btormc"'             ', "${boolector}/bin/btormc"' \
> +      --replace ', "aigbmc"'             ', "${aiger}/bin/aigbmc"'
> +
> +    substituteInPlace sbysrc/sby_core.py \
> +      --replace '##yosys-program-prefix##' '"${yosys}/bin/"'
> +
> +    substituteInPlace sbysrc/sby.py \
> +      --replace '/usr/bin/env python3' '${pythonEnv}/bin/python'

Those should be --replace-fail
