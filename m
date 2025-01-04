From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 04 Jan 2025 06:48:50 +0000
Message-ID: <369259.rc1902592241@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1902237335@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1902237335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902592241
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    makeFlagsArray+=(
> +      "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
> +      "SHELL_INTERPRETER=${lib.getExe bash}"
> +      "PREFIX="
> +      "PYTHONDIR=/lib/python${python3Packages.python.pythonVersion}/site-packages"
> +      "DESTDIR=$out"
> +    )
> +  '';

What? They're make flags. I used the makeFlagsArray instead of the makeFlags attribute because one of the flags requires the `out` environment variable.
