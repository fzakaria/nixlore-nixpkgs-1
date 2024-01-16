From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 16 Jan 2024 03:13:10 +0000
Message-ID: <273641.rc1452884755@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1452492261@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1452492261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1452884755
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
> +  '';
> +
> +  preConfigure = ''
> +    cd build_XX
> +  '';
> +
> +  nativeBuildInputs = with libsForQt5; [

 The double quotes were due to the following error:
```bash
Run if result/bin/nixpkgs-check-by-name --base "$base" .; then
  if result/bin/nixpkgs-check-by-name --base "$base" .; then
    exit 0
  else
    exitCode=$?
    echo "To run locally: ./maintainers/scripts/check-by-name.sh $GITHUB_BASE_REF https://github.com/$GITHUB_REPOSITORY.git"
    exit "$exitCode"
  fi
  shell: /usr/bin/bash -e {0}
  env:
    mergedSha: a4e7e7803169340212267591c521158dfea0f190
    base: /tmp/tmp.5Ni4eCkKHd
    TMPDIR: /home/runner/work/_temp
pkgs.simulide: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/si/simulide/package.nix { ... }` with a non-empty second argument.
Validation failed, see above errors
To run locally: ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
Error: Process completed with exit code 1.
```
Highlighting the following:
> This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/si/simulide/package.nix { ... }` with a non-empty second argument.

 An error that is understandable, but that **causes me confusion** because wouldn't it be kind of the same as what I'm doing in practice? Because as far as I understand the use of `libsForQt5.callPackage` is precisely a way of passing arguments that `callPackage` by default would not pass.  Or am I mistaken?
