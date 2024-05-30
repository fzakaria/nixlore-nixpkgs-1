From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 15:17:12 +0000
Message-ID: <315825.rc1620939029@nixpkgs.nixlore.dev>
In-Reply-To: <315825.rc1620295458@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.rc1620295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1620939029
X-GitHub-Login: markuskowa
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

Thanks for the tip. This is is actually the first solid technical argument against `with lib;`.

> BTW there is no such thing as unanimity in nixpkgs, but when 8 people

Consensus does note require unanimity, but we had issues that had more agreement than 8 thumbs up.
