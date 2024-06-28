From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 11:47:05 +0000
Message-ID: <272380.rc1658612366@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658612366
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

Could you use a normal shell as the interpreter here? That way you don't have to use anything like `builtins.storePath`, and the script won't have to rely on `NIX_PATH`.
