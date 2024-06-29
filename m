From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 05:20:19 +0000
Message-ID: <272380.rc1659601139@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1657713289@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1657713289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659601139
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,158 @@
> [...]
> +  echo y | ${jdk}/bin/keytool -importcert -file ca.cer -alias alias -keystore keystore -storepass "$MITM_CACHE_KS_PWD"
> +  export MITM_CACHE_KEYSTORE="$PWD/keystore"
> +  popd
> +  ${preBuildNoSandbox}
> +  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
> +  ${nsjail}/bin/nsjail \
> +    -N --keep_caps --chroot / --disable_rlimits \
> +    -T /home -T /root -R ${path} \

your solution doesn't work as it can't add packages such as `glib.dev` for Gradle to use. Either way, this particular issue is resolved as i've added the mount now.
