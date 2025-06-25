From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 15:31:24 +0000
Message-ID: <419487.rc2167018731@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2166507822@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2166507822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2167018731
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    )
> +  '';
> +
> +  postPatch = ''
> +    shopt -s globstar extglob nullglob
> +
> +    substituteInPlace bin/* **/*.py resource/server/systemd/timekpr.service \
> +      --replace-quiet /usr/lib/python3/dist-packages "$out"/${lib.escapeShellArg python3Packages.python.sitePackages}

This `substituteInPlace` is not for executables. Instead, it is for other resources and Python files that reference `/usr/lib/python3/dist-packages`. Basically it does things different from `wrapPythonPrograms`.
