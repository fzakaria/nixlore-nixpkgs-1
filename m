From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmpi: init at 1.0.0
Date: Tue, 02 Jul 2024 00:00:21 +0000
Message-ID: <323875.rc1661647814@nixpkgs.nixlore.dev>
In-Reply-To: <323875.patch.7837dcbf6f61@nixpkgs.nixlore.dev>
References: <323875@nixpkgs.nixlore.dev> <323875.patch.7837dcbf6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323875#discussion_r1661647814
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmpi/package.nix b/pkgs/by-name/tm/tmpi/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [ autoconf ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Create a wrapper for the script to set the correct environment variables
> +    mkdir -p $out/bin
> +    cat > $out/bin/tmpi <<EOF

curious if `wrapProgram` would work for you here.
