From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Thu, 26 Dec 2024 19:22:29 +0000
Message-ID: <367248.rc1898074025@nixpkgs.nixlore.dev>
In-Reply-To: <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1898074025
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp -a ../gildas-exe/* $out
> +    mv $out/$GAG_EXEC_SYSTEM $out/libexec
> +    cp admin/wrapper.sh $out/bin/imager
> +    chmod 755 $out/bin/imager

You might also be able to remove the `mkdir -p $out/bin` call this way

```suggestion
    install -Dm755 admin/wrapper.sh $out/bin/imager
```
