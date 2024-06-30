From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 08:08:13 +0000
Message-ID: <272380.rc1660097573@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2149976265@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2149976265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660097573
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

if `nix-shell` isn't in /nix or /run, this won't work (but it's possible to disable the sandbox anyway). I could `readlink` `which`'s output (also I should probably use command -v instead of `which`) to make sure it works in more conditions.
