From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Mon, 05 May 2025 11:10:30 +0000
Message-ID: <402598.rc2073251279@nixpkgs.nixlore.dev>
In-Reply-To: <402598.rc2066732613@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.rc2066732613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r2073251279
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-server/package.nix b/pkgs/by-name/at/atomic-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p source/server/assets_tmp
> +    cp -r ${atomic-browser}/* source/server/assets_tmp
> +  '';
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeBuildInputs = [ nasm ];
> +
> +  doCheck = false; # TODO(jl): broken upstream

I had to add the doCheck as False.  CI Log Shows Incorrect Usage of ` --log-level `
