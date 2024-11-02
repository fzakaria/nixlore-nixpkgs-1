From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Sat, 02 Nov 2024 11:57:15 +0000
Message-ID: <348979.rc1826555670@nixpkgs.nixlore.dev>
In-Reply-To: <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1826555670
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sed -i '55i #include <sys/sysmacros.h>' unyaffs.c
> +    sed -i '56i #endif' unyaffs.c
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D unyaffs -t $out/bin

```suggestion
    install -Dm755 unyaffs -t $out/bin
```

To prevent the build system from not marking us the executable bit...
