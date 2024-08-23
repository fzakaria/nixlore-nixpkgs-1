From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Fri, 23 Aug 2024 20:58:34 +0000
Message-ID: <328352.rc1729510034@nixpkgs.nixlore.dev>
In-Reply-To: <328352.rc1729386188@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.rc1729386188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1729510034
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook prebuild
> +
> +    # ignore the exit code as the installer
> +    # fails at optional steps due to read only FHS
> +    ${buildEnv}/bin/${buildEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"

I tried out the suggestion. Unfortunately the bubblewrap implementation of buildFHSEnv mounts the /nix as read only, and in doing so prevents the buildEnv from writing directly to $out. https://github.com/NixOS/nixpkgs/blob/245ce924200529111f41156ccd0689b646df6347/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L239

As a simple test I added 
```nix
${buildEnv}/bin/${buildEnv.name} -c "mkdir -p $out/bin"
```
before the installer command and it resulted in the following error during build:

```
mkdir: cannot create directory '/nix/store/vzd2vpkzim76i5w22bbiab9jgxyh2m7g-msecli-10.01.012024.00': Read-only file system
```
