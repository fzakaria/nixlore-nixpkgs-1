From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testlib: init at 0.9.41
Date: Thu, 29 Aug 2024 02:27:17 +0000
Message-ID: <338072.rc1735486781@nixpkgs.nixlore.dev>
In-Reply-To: <338072.patch.3495206296cf@nixpkgs.nixlore.dev>
References: <338072@nixpkgs.nixlore.dev> <338072.patch.3495206296cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338072#discussion_r1735486781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testlib/package.nix b/pkgs/by-name/te/testlib/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-AttzDYLDlpfL3Zvds6yBR/m6W/3UZKR+1LVylqOTQcw=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/include/testlib
> +    cp ${finalAttrs.src}/testlib.h $out/include/testlib/testlib.h

```suggestion
    install -Dt $out/include/testlib testlib.h
```
