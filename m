From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgtv-ip-control: init at 4.3.0
Date: Thu, 03 Jul 2025 06:00:12 +0000
Message-ID: <421943.rc2181921502@nixpkgs.nixlore.dev>
In-Reply-To: <421943.patch.f7171c04b5a1@nixpkgs.nixlore.dev>
References: <421943@nixpkgs.nixlore.dev> <421943.patch.f7171c04b5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421943#discussion_r2181921502
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgtv-ip-control/package.nix b/pkgs/by-name/lg/lgtv-ip-control/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ln -s ${./package-lock.json} package-lock.json
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin

```suggestion
```
`install` already creates parent directories, no need to `mkdir` them
