From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Wed, 27 Mar 2024 18:58:31 +0000
Message-ID: <287775.rc1541846392@nixpkgs.nixlore.dev>
In-Reply-To: <287775.patch.a0cfe5691b3a@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.patch.a0cfe5691b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1541846392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  '' + ''
> +    )
> +  '';
> +
> +  postFixup = ''
> +    # Move post-wrapping shebanged main script to final location, replace with symlink
> +    mv $out/bin/.rcu-wrapped $out/share/rcu/main.py
> +    ln -s $out/share/rcu/main.py $out/bin/.rcu-wrapped

Why not create the wrapper manually and directly point to the main.py script?
