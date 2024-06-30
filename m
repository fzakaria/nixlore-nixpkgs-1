From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undollar: migrate from nodePackages
Date: Sun, 30 Jun 2024 22:32:26 +0000
Message-ID: <323303.rc1660320477@nixpkgs.nixlore.dev>
In-Reply-To: <323303.patch.de35b39f80d6@nixpkgs.nixlore.dev>
References: <323303@nixpkgs.nixlore.dev> <323303.patch.de35b39f80d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323303#discussion_r1660320477
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv undollar.js $out/bin/$
> +    substituteInPlace $out/bin/$ \
> +      --replace-fail "/usr/bin/env node" "${lib.getExe nodejs}"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    mv undollar.js $out/bin/$
    substituteInPlace $out/bin/$ \
      --replace-fail "/usr/bin/env node" "${lib.getExe nodejs}"
    runHook postInstall
  '';
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages
