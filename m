From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppfront: init at 0.8.1
Date: Wed, 21 May 2025 17:38:53 +0000
Message-ID: <409126.rc2100835734@nixpkgs.nixlore.dev>
In-Reply-To: <409126.rc2099477955@nixpkgs.nixlore.dev>
References: <409126@nixpkgs.nixlore.dev> <409126.rc2099477955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409126#discussion_r2100835734
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppfront/package.nix b/pkgs/by-name/cp/cppfront/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      postInstall = ''
> +        installBin pure2-hello
> +      '';
> +
> +      doInstallCheck = true;
> +      postInstallCheck = ''
> +        $out/bin/pure2-hello | grep '^Hello \[world\]$' > /dev/null
> +      '';

The reason I used `passthru.tests` is because I wanted to test the package being used in `nativeBuildInputs`, specifically that `$CXX` wrapper correctly picks up installed headers and can be used for compilation of output files. In `checkPhase` I would have to point it to headers with `-I` flag.
