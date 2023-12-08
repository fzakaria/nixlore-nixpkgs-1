From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Fri, 08 Dec 2023 23:16:04 +0000
Message-ID: <272752.rc1421100097@nixpkgs.nixlore.dev>
In-Reply-To: <272752.patch.45901c42fc91@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev> <272752.patch.45901c42fc91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#discussion_r1421100097
X-GitHub-Login: jtojnar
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

I think there will be divergent behaviour for values like  `autoPatchelfIgnoreMissingDeps = [  "1" "foo.so"  ]`. But that is probably fine.
