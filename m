From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 15:30:46 +0000
Message-ID: <315825.rc1620960646@nixpkgs.nixlore.dev>
In-Reply-To: <315825.rc1620295458@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.rc1620295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1620960646
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ++ lib.optionals stdenv.isLinux [ wayland ];
> +
> +  preBuild = ''
> +    # replace variable from git cmd output
> +    sed -i '35,39c let git_hash=String::from("${version}");' build.rs
> +  '';
> +
> +  meta = with lib; {

I'm not really interested in arguing this on an individual PR, if you have a point to raise, please raise it on the issue itself
