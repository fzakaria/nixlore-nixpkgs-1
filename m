From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Sun, 28 Sep 2025 20:43:13 +0000
Message-ID: <319420.rc2386328225@nixpkgs.nixlore.dev>
In-Reply-To: <319420.rc1874458165@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev> <319420.rc1874458165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#discussion_r2386328225
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1448,6 +1448,12 @@ with pkgs;
>    #package writers
>    writers = callPackage ../build-support/writers { };
>  
> +  # Useful for creating /usr/bin/env in a build environment to run build scripts with #!/usr/bin/env shebang
> +  usrBinEnv = makeSetupHook { name = "create-usr-bin-env"; } (pkgs.writeText "create-usr-bin-env.sh" ''
> +    mkdir -m 0755 -p /usr/bin

Apparently with `requiredSystemFeatures = [ "uid-range" ];` (and required uid-range and cgroups settings&system features) derivation sandbox root permissions change, build user becomes root and `/` is owned by `root:root` with 0755 permissions, which would allow creation of /usr/bin/env

Not very clear if this is intentional and if it is considered a supported peculiarity
