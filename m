From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Mon, 21 Apr 2025 22:54:05 +0000
Message-ID: <400381.rc2053082246@nixpkgs.nixlore.dev>
In-Reply-To: <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev> <400381.patch.5116dffccb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#discussion_r2053082246
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -413,6 +453,12 @@ in
> [...]
>      })
>  
> +    (mkIf cfg.nixpkgs.enable {
> +      environment.systemPackages =
> +        [ ]
> +        ++ optionals cfg.doc.enable [
> +          nixpkgs-help
> +        ];

```suggestion
      environment.systemPackages = optional cfg.doc.enable nixpkgs-help;
```
No need to be this verbose.
