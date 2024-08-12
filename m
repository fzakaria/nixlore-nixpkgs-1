From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 08:49:05 +0000
Message-ID: <324127.rc1713380333@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713380333
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp log_conf.json $out/share
> +
> +    cp -r ann $out/${python3.sitePackages}/
> +
> +    makeWrapper ${lib.getExe python3.pkgs.gunicorn} $out/bin/machine-learning \

You could also accommodate for an overridable set of `outputs` by using variables such as

```suggestion
    makeWrapper ${lib.getExe python3.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
```
