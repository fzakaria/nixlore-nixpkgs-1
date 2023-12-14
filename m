From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Thu, 14 Dec 2023 16:54:59 +0000
Message-ID: <272752.rc1426987756@nixpkgs.nixlore.dev>
In-Reply-To: <272752.rc1421100097@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev> <272752.rc1421100097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#discussion_r1426987756
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -53,17 +53,25 @@ autoPatchelf() {
> [...]
> +    else
> +        readarray -td' ' ignoreMissingDepsArray < <(echo -n "$autoPatchelfIgnoreMissingDeps")
> +        local appendRunpathsArray=($appendRunpaths)
> +        local runtimeDependenciesArray=($runtimeDependencies)
> +        local patchelfFlagsArray=($patchelfFlags)
> +    fi
> +
>      if [ "$autoPatchelfIgnoreMissingDeps" == "1" ]; then

Check out 45901c42fc91c1d1d46a811b9578b4d92da98135 and give me your thoughts on that -- it has the added benefit of now correctly issuing a deprecation warning when the ignore all option is used but not the head of the array.
