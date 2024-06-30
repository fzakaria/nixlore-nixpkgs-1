From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 18:32:16 +0000
Message-ID: <272380.rc1660230735@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1660097573@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1660097573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660230735
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,148 @@
> [...]
> +    # bwrap isn't necessary, it's only used to prevent messy build scripts from touching ~
> +    ${bubblewrap}/bin/bwrap \
> +      --unshare-all --share-net --clearenv --chdir / --setenv HOME /homeless-shelter \
> +      --tmpfs /home --bind /tmp /tmp --ro-bind /nix /nix --ro-bind /run /run --proc /proc --dev /dev  \
> +      --ro-bind ${toString path} ${toString path} --ro-bind "$nixShell" "$nixShell" --bind "$MITM_CACHE_CERT_DIR" "$MITM_CACHE_CERT_DIR" \
> +      ${builtins.concatStringsSep " " (map (x: "--setenv ${x} \"\$${x}\"") keepSandbox)} \
> +      --setenv NIX_PATH nixpkgs=${toString path} ${bwrapFlags} \
> +      -- $(${pkgs.which}/bin/which nix-shell) --pure --run ${gradleScript} ${nixShellKeep} "$nixShell"

Personally, my system is very sensitive towards Nix versions, as I use Nix plugins, which are only binary compatible with a single Nix version at a time, so I think it's a good idea to use the system Nix version whenever possible
