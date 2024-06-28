From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 21:51:44 +0000
Message-ID: <272380.rc1659362702@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1658612366@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1658612366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659362702
X-GitHub-Login: chayleaf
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

I'd love to, but it's important to set the relevant `PATH`, `PKG_CONFIG_PATH`, etc variables, how do I do that?

My impression is that I have to:

1. get all the env vars of the derivation (I think toString on drvAttrs should do the trick? technically I should filter out the special case env vars, but I think it's fine if I leave them)
2. in a bash script:
   - clear path and set the env vars
   - run stdenv/setup

It does seem like the better solution if I get it to work, I can remove `patched-source.nix` in that case
