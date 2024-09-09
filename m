From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 19:24:57 +0000
Message-ID: <340829.rc1750812844@nixpkgs.nixlore.dev>
In-Reply-To: <340829.patch.c718e0209958@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev> <340829.patch.c718e0209958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#discussion_r1750812844
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -1,145 +1,81 @@
> [...]
>  
> -  selectSystem = attrs: attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  postPatch = ''
> +    substituteInPlace gui/tasks/distribution.js \
> +        --replace-fail 'function productVersion(extra_args) {' 'function productVersion(extra_args) { return "${version}";' \
> +        --subst-var-by electron_dist ${electron.dist} \
> +        --subst-var-by electron_version ${electron.version}
> +  '';

```suggestion
```
As you're already patching `distribution.js` in a `.patch` file, I'd recommend copying the `substituteInPlace` changes to that patch file for consistency.
