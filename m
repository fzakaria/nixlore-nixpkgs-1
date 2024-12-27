From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fvm: init at 3.2.1
Date: Fri, 27 Dec 2024 13:29:36 +0000
Message-ID: <368392.rc1898512922@nixpkgs.nixlore.dev>
In-Reply-To: <368392.patch.8427da32b1fe@nixpkgs.nixlore.dev>
References: <368392@nixpkgs.nixlore.dev> <368392.patch.8427da32b1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368392#discussion_r1898512922
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  postInstall = ''
> +    export HOME=$TMPDIR

```suggestion
    export HOME=$(mktemp -d)
```
