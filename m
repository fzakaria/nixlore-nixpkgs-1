From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:01:37 +0000
Message-ID: <416436.rc2411758380@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408245851@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408245851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411758380
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  extraLibs ? _: [ ],
> +  extraPkgs ? _: [ ],
> +  lib,
> +  libgcc,
> +  libz,
> +  plasticscm-client-core-unwrapped,
> +}:
> +buildFHSEnv {

Yes, `buildFSHEnv` is required here. I initially started with `autoPatchelfHook` but it did not work very well. The way some of the dependencies are loaded just necessitates an FSH environment for full compatibility (either that, or some really invasive/unstable patching). See [`unityhub`](https://github.com/NixOS/nixpkgs/blob/8913c168d1c56dc49a7718685968f38752171c3b/pkgs/by-name/un/unityhub/package.nix#L153).
