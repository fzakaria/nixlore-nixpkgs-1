From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Fri, 01 Dec 2023 10:02:19 +0000
Message-ID: <269767.rc1411876876@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411481384@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411481384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1411876876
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

Do you mean parallel by default only for the hook's `installPhase` or also for its `buildPhase` and `checkPhase`?

Moreover, when you say `enable by default`, do you mean checking if the `enableParallel*` variables are not set --- *i. e.*, the user passed, for instance, `enableParallelInstall = false;` on the derivation --- and only then disabling parallelization?
