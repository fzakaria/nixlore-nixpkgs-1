From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdriverio: init at 8.32.2
Date: Mon, 11 Mar 2024 11:13:47 +0000
Message-ID: <290867.rc1519550395@nixpkgs.nixlore.dev>
In-Reply-To: <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
References: <290867@nixpkgs.nixlore.dev> <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290867#discussion_r1519550395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdriverio/package.nix b/pkgs/by-name/we/webdriverio/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [ yq-go nodePackages.rimraf makeWrapper ];
> +
> +  prePatch = ''
> +    yq -i -o json '. + {"version":"${version}"}' package.json
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${nodejs}/bin/node $out/bin/wdio \

```suggestion
    makeWrapper ${lib.getExe nodejs} $out/bin/wdio \
```
