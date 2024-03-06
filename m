From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-backup: init at 0-unstable-2023-02-24
Date: Wed, 06 Mar 2024 22:04:25 +0000
Message-ID: <293368.rc1515215478@nixpkgs.nixlore.dev>
In-Reply-To: <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev> <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368#discussion_r1515215478
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
> @@ -14,14 +15,12 @@ python3.pkgs.buildPythonPackage {
> [...]
> +    python3
> +  ];
> 
> -  postInstall = ''
> -    mv -v $out/bin/spotify-backup.py $out/bin/spotify-backup
> +  installPhase = ''
> +    install -Dm755 spotify-backup.py $out/bin/spotify-backup
>    '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 spotify-backup.py $out/bin/spotify-backup
    runHook postInstall
  '';
```

when overriding phases, you need to run their hooks manually.
