From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Fri, 02 Aug 2024 09:08:36 +0000
Message-ID: <329272.rc1701553965@nixpkgs.nixlore.dev>
In-Reply-To: <329272.patch.60b0489ee327@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.patch.60b0489ee327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1701553965
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -104,10 +105,10 @@ writeTextFile {
>          --tmpfs /home --bind /tmp /tmp --ro-bind /nix /nix --ro-bind /run /run --proc /proc --dev /dev  \
>          --ro-bind ${toString path} ${toString path} --bind "$MITM_CACHE_CERT_DIR" "$MITM_CACHE_CERT_DIR" \
>          ${builtins.concatStringsSep " " (map (x: "--setenv ${x} \"\$${x}\"") keep)} \
> -        --setenv NIX_BUILD_SHELL bash ${bwrapFlags} ''${BWRAP_FLAGS:-} \
> +        --setenv NIX_BUILD_SHELL ${bash}/bin/bash ${bwrapFlags} ''${BWRAP_FLAGS:-} \

runtimeShell can be used like so
```suggestion
        --setenv NIX_BUILD_SHELL ${runtimeShell} ${bwrapFlags} ''${BWRAP_FLAGS:-} \
```
