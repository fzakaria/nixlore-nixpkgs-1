From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Fri, 02 May 2025 07:33:43 +0000
Message-ID: <403381.rc2071219507@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2071219507
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    #!nix-shell -i bash -p  common-updater-scripts curl
> +
> +    set -eu -o pipefail
> +
> +    version="$(curl -s https://api.github.com/repos/holepunchto/hypercore/tags | jq -r '.[0].name' | sed 's/^v//')"
> +
> +    update-source-version hypercore "$version"
> +  '';

We don't need to write an update script ourselves since the `nix-update-script` will work fine (don't forget to add it as an input, above)

```suggestion
  passthru.updateScript = nix-update-script { };
```
