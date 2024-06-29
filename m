From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 13:09:17 +0000
Message-ID: <272380.rc1659818148@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1658612366@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1658612366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659818148
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,168 @@
> [...]
> +    if mitmCachePort != null then "${toString mitmCachePort}"
> +    else "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
> +  keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
> +  # FIXME: storePath isn't allowed in pure evaluation mode. Is there a better way of pinning the dependencies?
> +  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') (availablePackages ++ [ bash coreutils ]);
> +  gradleScript = writeScript "gradle-commands.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell --pure ${lib.concatMapStringsSep " " (x: "--keep ${x}") keep} -i bash -p ${lib.concatStringsSep " " availablePackages'}

Ah, I see why that's needed.
Perhaps instead of passing an attribute to `nix-shell`, you could pass `pkg.drvPath` to it? That way you don't need to set up any evaluation related things in this sandbox. Make that `builtins.unsafeDiscardOutputDependency pkg.drvPath` so that it doesn't have to first build everything; an old Nix quirk we can't just get rid of easily. It's not unsafe, unless you expected to find realised outputs in those `.drv` files, which would be a bit silly.

Ultimately I want the `nix-shell` behavior you need to be part of Nixpkgs. `nix-shell` is mostly a Nixpkgs-only affair anyway. That will get rid of scope creep in Nix, give Nixpkgs and users a bit more freedom, and make mostly obsolete the ugliness I just described about `drvPath`s.
More context: https://github.com/NixOS/nix/issues/7501

For now I think you could just pass something like `builtins.unsafeDiscardOutputDependency pkg.drvPath` to `nix-shell`, where `pkg` is the "derivation" for the shell, which you can evaluate outside of the sandbox.
