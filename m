From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.6.1-unstable-2024-04-16
Date: Mon, 24 Jun 2024 20:22:40 +0000
Message-ID: <318718.rc1651569782@nixpkgs.nixlore.dev>
In-Reply-To: <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
References: <318718@nixpkgs.nixlore.dev> <318718.patch.1b6089e945d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318718#discussion_r1651569782
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notary/package.nix b/pkgs/by-name/no/notary/package.nix
> @@ -1,41 +1,24 @@
> [...]
> -  goPackagePath = "github.com/theupdateframework/notary";
> -
> -  installPhase = ''
> -    runHook preInstall
> -    install -D bin/notary $out/bin/notary
> -    runHook postInstall
> -  '';
> +  vendorHash = null;

```suggestion
  vendorHash = null;
  
    tags = [
    "pkcs11"
  ];

  ldflags = [
    "-X github.com/theupdateframework/notary/version.NotaryVersion=${version}"
  ];
```

See https://github.com/notaryproject/notary/blob/master/Makefile#L19
https://github.com/notaryproject/notary/blob/master/Makefile#L15
