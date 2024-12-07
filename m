From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Sat, 07 Dec 2024 13:53:10 +0000
Message-ID: <319420.rc1874458165@nixpkgs.nixlore.dev>
In-Reply-To: <319420.patch.b57faa0cf219@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev> <319420.patch.b57faa0cf219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#discussion_r1874458165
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

I'm getting
```
mkdir: cannot create directory '/usr': Permission denied
```
and `ls -la / && id` from that hook looks like so
```
total 0
drwxr-x---   1 nobody nixbld   48 Dec  7 13:51 .
drwxr-x---   1 nobody nixbld   48 Dec  7 13:51 ..
drwxr-xr-x   1 nobody nogroup   4 Dec  7 13:51 bin
drwx------   1 nixbld nixbld    0 Dec  7 13:51 build
drwxr-xr-x   1 nobody nogroup 120 Dec  7 13:51 dev
dr-xr-xr-x   1 nobody nogroup  32 Dec  7 13:51 etc
drwxr-xr-x   1 nobody nogroup  10 Dec  7 13:51 nix
dr-xr-xr-x 418 nobody nogroup   0 Dec  7 13:51 proc
drwxrwxrwt   1 nobody nogroup   0 Dec  7 13:51 tmp

uid=1000(nixbld) gid=100(nixbld) groups=100(nixbld)
```
