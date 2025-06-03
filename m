From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Tue, 03 Jun 2025 05:41:43 +0000
Message-ID: <412370.rc2122760484@nixpkgs.nixlore.dev>
In-Reply-To: <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev> <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2122760484
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib/python${python3.pythonVersion}/site-packages
> +    cp -r $src/* $out/lib/python${python3.pythonVersion}/site-packages/
> +    ln -s $out/lib/python${python3.pythonVersion}/site-packages/main.py $out/bin/recuperabit
> +    chmod +x $out/bin/recuperabit
> +    runHook postInstall
> +  '';

Is it intentional removing `$out/bin`? https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2122757425
