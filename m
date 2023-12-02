From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sat, 02 Dec 2023 19:33:01 +0000
Message-ID: <269767.rc1412859725@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411481384@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411481384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1412859725
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
> @@ -0,0 +1,59 @@
> [...]
> +
> +haredoInstallPhase() {
> +    runHook preInstall
> +
> +    local installTargets
> +    read -ra installTargets <<<"${haredoInstallTargets:-"install"}"
> +    echoCmd "haredo install targets" "${installTargets[@]}"
> +    haredo ${enableParallelInstalling:+"-j${NIX_BUILD_CORES}"} "${installTargets[@]}"

I've taken a look at the [cmake hook](https://github.com/NixOS/nixpkgs/blob/ab3ea20adfe05a2328b4991612912ef7db67af83/pkgs/by-name/cm/cmake/setup-hook.sh#L128C16-L128C22) like you mentioned and changed `haredo`'s setup-hook behavior: now, to disable parallelism, the user must explicitly set the respective `enableParallel*` attribute to false. Any other case, that is, setting it to true or not setting it at all will enable parallelism.
