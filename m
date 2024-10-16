From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Wed, 16 Oct 2024 11:26:13 +0000
Message-ID: <348979.rc1802914504@nixpkgs.nixlore.dev>
In-Reply-To: <348979.rc1802733585@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.rc1802733585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1802914504
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sed -i '54i #include <sys/sysmacros.h>' unyaffs.c
> +  '';
> +
> +  installPhase = ''
> +    install -D unyaffs -t $out/bin
> +  '';
> +
> +  meta = with lib; {

In which cases should it be `meta = with lib; {` if any? since I've seen other packages done like this from which I copied this structure.
This will modify the below to:
```
    license = lib.licenses.gpl2Only;
    platforms = lib.platforms.unix;
 ```
