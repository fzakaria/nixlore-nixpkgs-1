From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coppwr: init at 1.5.1
Date: Tue, 02 Apr 2024 11:40:03 +0000
Message-ID: <300649.rc1547700075@nixpkgs.nixlore.dev>
In-Reply-To: <300649.patch.094fc5c60ca7@nixpkgs.nixlore.dev>
References: <300649@nixpkgs.nixlore.dev> <300649.patch.094fc5c60ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300649#discussion_r1547700075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coppwr/package.nix b/pkgs/by-name/co/coppwr/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  preBuild = ''
> +    mkdir -p $out/share/{applications,icons}
> +    mkdir $out/metainfo
> +
> +    install -m 444 \
> +        -D $src/assets/io.github.dimtpap.coppwr.desktop \
> +        -t $out/share/applications
> +    cp $src/assets/io.github.dimtpap.coppwr.metainfo.xml $out/metainfo/

```suggestion
    install -m 444 \
      -D $src/assets/io.github.dimtpap.coppwr.metainfo.xml \
      -t $out/share/metainfo
```

It should be in `share/metainfo` (Checked with `nix-locate` in `nix-index-database`)

![image](https://github.com/NixOS/nixpkgs/assets/42209822/2d311253-ea4a-441a-93ab-58853a07860f)
