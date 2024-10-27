From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zip2hashcat: init at 1.0
Date: Sun, 27 Oct 2024 05:02:49 +0000
Message-ID: <351559.rc1817982506@nixpkgs.nixlore.dev>
In-Reply-To: <351559.patch.c387b01c7dec@nixpkgs.nixlore.dev>
References: <351559@nixpkgs.nixlore.dev> <351559.patch.c387b01c7dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351559#discussion_r1817982506
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zip2hashcat/package.nix b/pkgs/by-name/zi/zip2hashcat/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    # Upstream 1.0 tag has no content
> +    rev = "462bd94ea30d69a0810ca9bb3d056aa0f5393d57";
> +    hash = "sha256-+hbDTGSDUxA7M8gBI/TViJ2ZvheNxlonYC/aFLvgPW8=";
> +  };
> +
> +  buildPhase = ''
> +    $CC zip2hashcat.c -o zip2hashcat
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    $CC zip2hashcat.c -o zip2hashcat
    
    runHook postBuild
  '';
```
