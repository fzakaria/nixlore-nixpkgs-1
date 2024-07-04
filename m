From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Thu, 04 Jul 2024 05:59:28 +0000
Message-ID: <303758.rc1665168735@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1665092136@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1665092136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1665168735
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  postBuilPhase = ''
> +    ln -s $out/lib/systemd/system/gvmd.service $out/etc/systemd/system/multi-user.target.wants/gvmd.service
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p \
> +      $out/var/lib/gvm/gvmd/gvm-checking \
> +      $out/run/gvmd/gvmd.pid

what will be the best way to approach this [error](https://forum.greenbone.net/t/gvm-checking-not-found/13537/7). reason for the postintsall.
