From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:01:47 +0000
Message-ID: <416436.rc2411758694@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408289872@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408289872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411758694
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;

> `dontFixup` is actually harmful here, because you'll want it to automatically patch the binaries

In this case, `*-unwrapped` is meant to be a clean representation of the Debian package with Nix's path structure (e.g. `/bin` instead of `/usr/bin`). As explained above, `buildFSHEnv` is required so we don't want the binaries to be touched here.

But I'll look into the other points.
