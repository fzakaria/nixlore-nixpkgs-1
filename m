From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: init at 3.0.41
Date: Tue, 18 Feb 2025 17:41:06 +0000
Message-ID: <368948.rc1960215879@nixpkgs.nixlore.dev>
In-Reply-To: <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
References: <368948@nixpkgs.nixlore.dev> <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368948#discussion_r1960215879
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "filen-desktop";
> +  version = "3.0.41";
> +
> +  arch = builtins.head (builtins.split "-" stdenv.hostPlatform.system);
> +
> +  src = fetchurl {
> +    url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_linux_${arch}.AppImage";
> +    sha256 = "sha256-Nao5By8Z8lMbRcp2Mgw+xaiiFzUxCm6S3SAE5FfDZpk=";

```suggestion
    hash = "sha256-Nao5By8Z8lMbRcp2Mgw+xaiiFzUxCm6S3SAE5FfDZpk=";
```

please use `hash` instead of `sha256`.
