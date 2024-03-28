From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Thu, 28 Mar 2024 08:41:17 +0000
Message-ID: <287775.rc1542519612@nixpkgs.nixlore.dev>
In-Reply-To: <287775.rc1541846392@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.rc1541846392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1542519612
X-GitHub-Login: OPNA2608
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

Implemented what I *think* you were asking for.
