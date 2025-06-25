From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 15:35:37 +0000
Message-ID: <419487.rc2167027242@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2166525196@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2166525196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2167027242
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +  # We need to manually inject $PYTHONPATH here, because `buildPythonApplication` does not recognize timekpr's executables as Python scripts, and therefore it does not automatically inject $PYTHONPATH into them.
> +  postInstall = ''
> +    for executable in $out/bin/*
> +    do
> +      wrapProgram "$executable" --prefix PYTHONPATH : "$PYTHONPATH"
> +    done
> +  '';

The executables in this package is in a shebang only format, which is not recognized by `wrapPythonPrograms`.
