From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Sun, 10 Aug 2025 17:51:50 +0000
Message-ID: <402608.rc2265379189@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2265379189
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    cp -r ${src}/* $out/bin/
> +    echo '#!${python3}/bin/python' > $out/bin/${pname}
> +    cat ${src}/satochip_utils.py >> $out/bin/${pname}
> +    chmod +x $out/bin/${pname}
> +  '';

```suggestion
  preInstall = ''
    mkdir -p $out/bin
    mkdir -p $out/lib
    cp -r ${src}/* $out/bin/
    echo '#!${python3}/bin/python' > $out/bin/Satochip-Utils
    cat ${src}/satochip_utils.py >> $out/bin/Satochip-Utils
    chmod +x $out/bin/Satochip-Utils
  '';
```
- #277994
