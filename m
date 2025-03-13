From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slacky: init at 0.0.5
Date: Thu, 13 Mar 2025 16:42:21 +0000
Message-ID: <375653.rc1993926433@nixpkgs.nixlore.dev>
In-Reply-To: <375653.patch.8780a0227347@nixpkgs.nixlore.dev>
References: <375653@nixpkgs.nixlore.dev> <375653.patch.8780a0227347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375653#discussion_r1993926433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons
> +    ln -s $out/lib/node_modules/${pname}/build/icons/icon.png $out/share/icons/${pname}.png
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/lib/node_modules/${pname}/

```suggestion
    ln -s $out/lib/node_modules/slacky/build/icons/icon.png $out/share/icons/slacky.png
    makeWrapper ${electron}/bin/electron $out/bin/slacky \
      --add-flags $out/lib/node_modules/slacky/
```
