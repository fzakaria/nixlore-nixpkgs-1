From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Fri, 06 Jun 2025 19:39:14 +0000
Message-ID: <414273.rc2132814434@nixpkgs.nixlore.dev>
In-Reply-To: <414273.rc2130767760@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.rc2130767760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2132814434
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    hash = "sha256-RJ9O1KsDHmMkTCIFUrcSUkA5ijTsxmoI939QCsCib0Y=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./setup.py \
> +      --replace-fail "/bin/bash" "${lib.getExe bash}"
> +    substituteInPlace ./cypari/handle_error.pyx \
> +      --replace-fail "not a function in function call" "not a function in function cal"

It should already be there:
`    # final character is stripped from PARI error messages for some reason`
