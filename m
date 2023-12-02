From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sat, 02 Dec 2023 18:01:08 +0000
Message-ID: <269767.rc1412847465@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411481384@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411481384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1412847465
X-GitHub-Login: SuperSandro2000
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

I mean if it just works, just enable it for all like we do with cmake.

> do you mean checking if the `enableParallel*` variables are not set --- _i. e._, the user passed, for instance, `enableParallelInstall = false;` on the derivation --- and only then disabling parallelization?

Only disable it when it is set explicitly to false. If people for some reason set it to true, maybe in an overlay, then keep it enabled.

Would that generally work?
