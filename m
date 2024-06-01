From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-vortex-ubuntu-theme: init at 0-unstable-2024-05-05
Date: Sat, 01 Jun 2024 14:21:55 +0000
Message-ID: <315960.rc1623230654@nixpkgs.nixlore.dev>
In-Reply-To: <315960.patch.790a585f8128@nixpkgs.nixlore.dev>
References: <315960@nixpkgs.nixlore.dev> <315960.patch.790a585f8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315960#discussion_r1623230654
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix b/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/plymouth/themes/vortex-ubuntu
> +    cp vortex-ubuntu/* $out/share/plymouth/themes/vortex-ubuntu
> +    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;

```suggestion
    substituteInPlace $out/share/plymouth/themes/vortex-ubuntu/vortex-ubuntu.plymouth \
      --replace-fail "/usr/" "$out/"
```
