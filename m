From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardust-xr-server: init at 0.44.1
Date: Wed, 03 Jul 2024 18:48:35 +0000
Message-ID: <324375.rc1664613036@nixpkgs.nixlore.dev>
In-Reply-To: <324375.patch.adc862328fc8@nixpkgs.nixlore.dev>
References: <324375@nixpkgs.nixlore.dev> <324375.patch.adc862328fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324375#discussion_r1664613036
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    # file version that was wanted from GitHub directly, but at least this way it comes from Nixpkgs.. so meh
> +    cp ${cpm-cmake}/share/cpm/CPM.cmake $sk/build/cpm/CPM_0.32.2.cmake
> +  '';
> +
> +  passthru.updateScript = writeScript "envision-update" ''
> +    source ${builtins.head (gitUpdater { })}
> +    cp $tmpdir/Cargo.lock ./pkgs/by-name/en/envision-unwrapped/Cargo.lock
> +  '';

Todo: fix the envision reference I forgot to change
