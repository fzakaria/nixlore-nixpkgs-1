From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-cursors: init at unstable-2023-11-30
Date: Fri, 01 Dec 2023 15:11:29 +0000
Message-ID: <271281.rc1412230016@nixpkgs.nixlore.dev>
In-Reply-To: <271281.patch.98c619e4174e@nixpkgs.nixlore.dev>
References: <271281@nixpkgs.nixlore.dev> <271281.patch.98c619e4174e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271281#discussion_r1412230016
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-cursors/package.nix b/pkgs/by-name/ma/material-cursors/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons
> +    cp -r dist/* $out/share/icons/
> +
> +    runHook postInstall
> +  '';

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
