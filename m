From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapret: init as 0-unstable-2024-07-16
Date: Tue, 16 Jul 2024 15:15:46 +0000
Message-ID: <327675.rc1679603947@nixpkgs.nixlore.dev>
In-Reply-To: <327675.rc1679589429@nixpkgs.nixlore.dev>
References: <327675@nixpkgs.nixlore.dev> <327675.rc1679589429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327675#discussion_r1679603947
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    cp $src/init.d/sysv/functions $out/usr/share/zapret/init.d/sysv/functions
> +    cp $src/init.d/sysv/zapret $out/usr/share/zapret/init.d/sysv/init.d
> +
> +    substituteInPlace $out/usr/share/zapret/init.d/sysv/functions \
> +      --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret"
> +
> +    # i think the most of it can be overrided by env
> +    cp $src/config $out/usr/share/zapret

Indeed, it is. I will remove config and sourcing config from source file
