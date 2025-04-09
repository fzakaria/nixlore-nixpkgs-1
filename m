From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Wed, 09 Apr 2025 00:07:36 +0000
Message-ID: <392643.rc2034191499@nixpkgs.nixlore.dev>
In-Reply-To: <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev> <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#discussion_r2034191499
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-jynNpi9XRaLLW1rbvFTgX5CHDoJxagFpx9nGK0F2H0Y=";
> +
> +  nativeBuildInputs = [
> +    helm
> +    sops
> +  ];

```suggestion
  ];
  
  passthru.updateScript = nix-update-script { };
```
This will make a bot automagically bump the package and open a PR everytime the upstream version changes, which you can then approve and merge yourself with the approval bot
