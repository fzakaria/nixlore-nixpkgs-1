From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 09:02:19 +0000
Message-ID: <324127.rc1713397098@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713380333@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713380333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713397098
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

I'd rather treat phases and ad hoc hooks as normal hooks. This makes it easier to use `.override[Python]Attrs` and simplifies refactoring. Not a blocker of course
