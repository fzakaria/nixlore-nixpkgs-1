From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 12:47:00 +0000
Message-ID: <400088.rc2063584078@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063584078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r chasemapper $out/
> +    cp -r static $out/
> +    cp -r templates $out/
> +    install horusmapper.py $out/
> +    echo "#!${bash}/bin/bash" > $out/bin/chasemapper
> +    echo $out/horusmapper.py '"$@"' >> $out/bin/chasemapper
> +    chmod +x $out/bin/chasemapper

Wouldn't it be better to create that with `writeShellApplication`?
