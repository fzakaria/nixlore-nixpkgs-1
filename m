From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sun, 03 Dec 2023 13:46:23 +0000
Message-ID: <269767.rc1413082883@nixpkgs.nixlore.dev>
In-Reply-To: <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1413082883
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +    runHook postInstall
> +}
> +
> +if [[ -z "${dontUseHaredoBuild-}" && -z "${buildPhase-}" ]]; then
> +    buildPhase="haredoBuildPhase"
> +fi
> +
> +if [[ -n "${useHaredoCheck-}" && -z "${checkPhase-}" ]]; then

@SuperSandro2000, regarding the hook's `checkPhase`, should it be on by default --- like [`just`'s](https://github.com/NixOS/nixpkgs/blob/7975a2ccd43afa4799f1ef1a9c6ec64b6be6b19f/pkgs/development/tools/just/setup-hook.sh#L52) --- or turned on explicitly by the user --- like it is when using `stdenv.mkDerivation`?
