From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.4.1 -> 0.5.0
Date: Sun, 28 Jan 2024 19:15:22 +0000
Message-ID: <284139.rc1468922133@nixpkgs.nixlore.dev>
In-Reply-To: <284139.patch.b2b16180e200@nixpkgs.nixlore.dev>
References: <284139@nixpkgs.nixlore.dev> <284139.patch.b2b16180e200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284139#discussion_r1468922133
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -6,26 +6,31 @@
> [...]
>  
>    # Skip test that currently doesn't work
>    checkFlags = [ "--skip=execute::test::shell_code_execution" ];
>  
> +  # Check that the binary runs fine
> +  postInstall = ''
> +    $out/bin/presenterm --version
> +  '';

this should be moved to passthru, using `testers.testVersion`.
