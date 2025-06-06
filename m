From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Fri, 06 Jun 2025 02:01:24 +0000
Message-ID: <414273.rc2131328711@nixpkgs.nixlore.dev>
In-Reply-To: <414273.rc2130767760@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.rc2130767760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2131328711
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

I don't know why, but the final character is removed from every PARI error message. The pypi wheel doesn't have this bug.
