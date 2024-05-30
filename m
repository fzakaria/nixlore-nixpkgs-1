From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 09:01:02 +0000
Message-ID: <315825.rc1620295458@nixpkgs.nixlore.dev>
In-Reply-To: <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1620295458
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

```suggestion
  meta = {
```

tracking issue: #292468
discouraged as it leads to ambiguous `with`s
