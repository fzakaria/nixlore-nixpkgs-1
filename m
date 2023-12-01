From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Fri, 01 Dec 2023 01:03:42 +0000
Message-ID: <269767.rc1411481384@nixpkgs.nixlore.dev>
In-Reply-To: <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1411481384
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

Can we enable parallel by default?
