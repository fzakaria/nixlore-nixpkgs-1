From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:20:09 +0000
Message-ID: <272380.rc1428662206@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785114769@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428662206
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +  export MITM_CACHE_CA="$PWD/ca.cer"
> +  export MITM_CACHE_KS_PWD="$(head -c10 /dev/random | base32)"
> +  echo y | ${jdk}/bin/keytool -importcert -file ca.cer -alias alias -keystore keystore -storepass "$MITM_CACHE_KS_PWD"
> +  export MITM_CACHE_KEYSTORE="$PWD/keystore"
> +  popd
> +  ${preBuildNoSandbox}
> +  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
> +  ${nsjail}/bin/nsjail \

`nsjail` is only supported on linux so prevents `.updateDeps` from building on darwin and other platforms. Would it be possible to conditionally enable the sandbox only for linux? Or could possibly call the nix daemon as a cross platform sandbox.
