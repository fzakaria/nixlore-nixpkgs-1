From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Thu, 07 Nov 2024 21:36:56 +0000
Message-ID: <353530.rc1833401104@nixpkgs.nixlore.dev>
In-Reply-To: <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev> <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#discussion_r1833401104
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
> @@ -0,0 +1,81 @@
> [...]
> +    export PATH=$(lib.makeBinPath [ postgresql ]):$PATH
> +  '';
> +
> +  buildOffline = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/pljavabuild
> +    cp -r *   $out/pljavabuild

This dance of moving it into a transient directory in `$out` first and then moving it to the final places seems a little odd.
Any specific reason this is done instead of copying everything to the correct place in the first place?
