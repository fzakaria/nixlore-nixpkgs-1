From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 02 Feb 2026 23:57:17 +0000
Message-ID: <376299.rc2756512338@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2751745200@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2751745200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2756512338
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +              ${preInstall}
> +
> +              bun install \
> +                  --force \
> +                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
> +                  ${lib.escapeShellArgs installFlags} \
> +                  --frozen-lockfile

Soooo, I did a little testing myself, and I replaced the timestamp bytes inside the manifest by 0s:
```
for manifest in $(ls $BUN_INSTALL_CACHE_DIR/*.npm); 
  printf '\x00\x00\x00\x00' | dd of="$manifest" count=4 seek=96 bs=1 conv=notrunc
done
```

As bun needs to know the timestamp because it will not accept any cache which is outside the range of `[minimum-release-age - 7 days, minimum-release-age]` (after checking the code of bun), it needs to be reintroduced into the manifests when building the package:
```
    for manifest in $(ls $BUN_INSTALL_CACHE_DIR/*.npm); do
      echo -ne $(printf '%x' $(($(date +%s) + 300)) | tac -rs .... | sed 's/../\\x&/g') | dd of="$manifest" count=4 seek=96 bs=1 conv=notrunc
    done
```

It does not have any issues with mismatch FOD anymore, but I don't really know if this method will be accepted by nixpkgs...
