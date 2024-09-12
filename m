From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Thu, 12 Sep 2024 02:30:48 +0000
Message-ID: <336363.rc1756003845@nixpkgs.nixlore.dev>
In-Reply-To: <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1756003845
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "hufrea";
> +    repo = "byedpi";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-Sf5Ik8+9nKhum4/faGf44Y/gQggldyRsFUVmd9XPKOA=";
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 ciadpi $out/bin/ciadpi

```suggestion
    runHook preInstall
    install -Dm755 ciadpi $out/bin/ciadpi
    runHook postInstall
```
