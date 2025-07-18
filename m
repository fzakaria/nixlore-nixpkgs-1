From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Fri, 18 Jul 2025 17:07:59 +0000
Message-ID: <380398.rc2216536372@nixpkgs.nixlore.dev>
In-Reply-To: <380398.patch.7dfb264fa27f@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.patch.7dfb264fa27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r2216536372
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phoenix/package.nix b/pkgs/by-name/ph/phoenix/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A suite of configurations & advanced modifications for Mozilla Firefox with a focus on privacy, security, freedom, & usability";
> +    homepage = "https://phoenix.celenity.dev";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Plus;
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
```

Not _exactly_ bytecode but this is seemingly pulling build artifacts we don't control, so the provenance certainly isn't `fromSource`.
