From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: init at 0.1.0
Date: Thu, 12 Jun 2025 09:06:41 +0000
Message-ID: <415888.rc2142123676@nixpkgs.nixlore.dev>
In-Reply-To: <415888.patch.01105d002159@nixpkgs.nixlore.dev>
References: <415888@nixpkgs.nixlore.dev> <415888.patch.01105d002159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415888#discussion_r2142123676
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "container";
> +    maintainers = with lib.maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

If installing pre-built binary is the best way forward please add:

```suggestion
    ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```

That said, I'd much prefer if this package could be built from source
