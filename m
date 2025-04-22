From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm-nm: declare all unix platforms as officially supported
Date: Tue, 22 Apr 2025 16:53:35 +0000
Message-ID: <400881.rc2054494739@nixpkgs.nixlore.dev>
In-Reply-To: <400881.patch.11effb9b9872@nixpkgs.nixlore.dev>
References: <400881@nixpkgs.nixlore.dev> <400881.patch.11effb9b9872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400881#discussion_r2054494739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm-nm/package.nix b/pkgs/by-name/sl/slurm-nm/package.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
>      description = "Generic network load monitor";
>      homepage = "https://github.com/mattthias/slurm";
>      license = licenses.gpl2Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    platforms = platforms.unix;
```

https://github.com/mattthias/slurm#slurm-was-tested-on

Don't only mark platforms you tested. Assume all platforms mentioned by upstream works. Only mark badPlatforms when you know it doesn't work.
