From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: init at 3.0.41
Date: Tue, 18 Feb 2025 17:44:13 +0000
Message-ID: <368948.rc1960220122@nixpkgs.nixlore.dev>
In-Reply-To: <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
References: <368948@nixpkgs.nixlore.dev> <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368948#discussion_r1960220122
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      Encrypted Cloud Storage built for your Desktop.
> +      Sync your data, mount network drives, collaborate with others and access files natively — powered by robust encryption and seamless integration.
> +    '';
> +    mainProgram = "filen-desktop";
> +    platforms = [ "x86_64-linux" ];
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with maintainers; [ smissingham ];
> +  };

```suggestion
  meta = {
    homepage = "https://filen.io/products/desktop";
    downloadPage = "https://github.com/FilenCloudDienste/filen-desktop/releases/";
    description = "Filen Desktop Client for Linux";
    longDescription = ''
      Encrypted Cloud Storage built for your Desktop.
      Sync your data, mount network drives, collaborate with others and access files natively — powered by robust encryption and seamless integration.
    '';
    mainProgram = "filen-desktop";
    platforms = [ "x86_64-linux" ];
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ smissingham ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```

1. Please avoid using `with lib`;
2. Please add `sourceProvenance` part when the package is patched from a binary tarball.
