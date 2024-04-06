From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sat, 06 Apr 2024 10:33:05 +0000
Message-ID: <302057.rc1554564016@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1554564016
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix
> @@ -7,47 +7,43 @@
> [...]
>      chmod +x $out/share/pwndbg/gdbinit.py
> +
>      makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
>        --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
>        --prefix PATH : ${binPath} \
> -      --set NIX_PYTHONPATH ${pythonPath}
> +      --set PYTHONPATH ${pythonPath} \
> +      --set PWNDBG_VENV_PATH PWNDBG_PLEASE_SKIP_VENV

In next pwndbg release env will be removed (this is internal undocummented env) `PWNDBG_VENV_PATH=PWNDBG_PLEASE_SKIP_VENV`
Please create empty file .skip-venv
