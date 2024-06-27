From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 27 Jun 2024 05:03:33 +0000
Message-ID: <272380.rc1656415541@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1653252510@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1653252510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1656415541
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +  popd
> +  ${preBuildNoSandbox}
> +  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
> +  ${nsjail}/bin/nsjail \
> +    -N --keep_caps --chroot / --disable_rlimits \
> +    -T /home -T /root -R ${path} \
> +    ${lib.escapeShellArgs (map (x: "-E${x}") keep)} \
> +    -E NIX_PATH=nixpkgs=${path} \

interesting, in all-packages.nix it's defined as simply `../..`
