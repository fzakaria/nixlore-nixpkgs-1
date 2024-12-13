From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Fri, 13 Dec 2024 13:36:02 +0000
Message-ID: <358030.rc1883947302@nixpkgs.nixlore.dev>
In-Reply-To: <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1883947302
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  npmDepsHash = "sha256-PfnZ61m8VulRm18R3aqnIPrCXAy0DOOCUPIgr2eFrbk=";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/var/www
> +    cp -r vuetorrent $out/var/www/vuetorrent

```suggestion
    mkdir -p $out/share
    cp -r vuetorrent $out/share/vuetorrent
```

I did a `rg out/var/www/` in `nixpkgs`, and found nothing. I think `$out/share` is better.
