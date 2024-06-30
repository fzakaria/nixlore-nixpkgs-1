From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 21:27:51 +0000
Message-ID: <272380.rc1660311386@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2150198168@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2150198168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660311386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,147 @@
> [...]
> +  if [ -n "$useBwrap" ]; then
> +    # bwrap isn't necessary, it's only used to prevent messy build scripts from touching ~
> +    ${bubblewrap}/bin/bwrap \
> +      --unshare-all --share-net --clearenv --chdir / --setenv HOME /homeless-shelter \
> +      --tmpfs /home --bind /tmp /tmp --ro-bind /nix /nix --ro-bind /run /run --proc /proc --dev /dev  \
> +      --ro-bind ${toString path} ${toString path} --ro-bind "$nixShell" "$nixShell" --bind "$MITM_CACHE_CERT_DIR" "$MITM_CACHE_CERT_DIR" \
> +      ${builtins.concatStringsSep " " (map (x: "--setenv ${x} \"\$${x}\"") keepSandbox)} \
> +      --setenv NIX_PATH nixpkgs=${toString path} ${bwrapFlags} ''${BWRAP_FLAGS:-} \

```suggestion
      ${bwrapFlags} ''${BWRAP_FLAGS:-} \
```
