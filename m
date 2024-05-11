From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 19:47:17 +0000
Message-ID: <310194.rc1597498866@nixpkgs.nixlore.dev>
In-Reply-To: <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597498866
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -0,0 +1,237 @@
> [...]
> +    env = {
> +      BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
> +      BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
> +    };
> +
> +    installFlags = [ "sysconfdir=$(out)/etc" ];
> +
> +    doInstallCheck = true;

Nixpkgs doesn't provide a `mesonInstallCheckPhase` or `ninjaInstallCheckPhase`, so you'll need to override `installCheckPhase` yourself or the functional tests won't be run
