From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 2.0.3
Date: Mon, 28 Oct 2024 22:28:51 +0000
Message-ID: <337272.rc1819852213@nixpkgs.nixlore.dev>
In-Reply-To: <337272.patch.18670f5b505d@nixpkgs.nixlore.dev>
References: <337272@nixpkgs.nixlore.dev> <337272.patch.18670f5b505d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337272#discussion_r1819852213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camilladsp/package.nix b/pkgs/by-name/ca/camilladsp/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    url = "https://github.com/HEnquist/camilladsp/releases/download/v${finalAttrs.version}/camilladsp-${finalAttrs.os}-${finalAttrs.arch}.${finalAttrs.archiveExtension}";
> +    hash = "${finalAttrs.hash}";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/bin/
> +    cp -r $srcDarwin/* $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/bin/
    cp -r $src/* $out/bin/
    runHook postInstall
  '';
```
