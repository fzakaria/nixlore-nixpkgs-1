From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Mon, 06 Oct 2025 20:06:35 +0000
Message-ID: <416436.rc2408289872@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.745166845936@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.745166845936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2408289872
X-GitHub-Login: dtomvan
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

- `dontPatch` isn't needed if there's nothing to do during `patchPhase'
- `dontConfigure` idem
- `doCheck = false` is the default IIRC
- `dontFixup` is actually harmful here, because you'll want it to automatically patch the binaries with the dependencies in the rpath instead of how you're currently doing it with `buildFHSEnv`. Good example of a deb package that's repackaged as a Nix package: [github-desktop](https://github.com/NixOS/nixpkgs/blob/0301eaa4b1d40d8cb31534e35720c6328ee08f55/pkgs/by-name/gi/github-desktop/package.nix)

Edit: I see stripping needs to be prevented. You can use `dontStrip` for that.
