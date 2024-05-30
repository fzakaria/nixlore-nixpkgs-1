From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 11:45:18 +0000
Message-ID: <315825.rc1620552296@nixpkgs.nixlore.dev>
In-Reply-To: <315825.rc1620295458@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.rc1620295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1620552296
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

That particular use of `with` seems to be appropriate. It only applies to the very limited scope of `meta`. I have seen this comment many times in reviews. However, all the articles and issues mention problems with `with` never rule out its for a limited scope. Could you maybe elaborate, why it should not be used here?
