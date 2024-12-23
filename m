From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Mon, 23 Dec 2024 02:04:42 +0000
Message-ID: <350645.rc1895157195@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1895157195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pds.nix b/nixos/tests/pds.nix
> @@ -0,0 +1,32 @@
> [...]
> +        settings = {
> +          PDS_PORT = "3000";
> +          PDS_HOSTNAME = "example.com";
> +
> +          # DO NOT USE IN PRODUCTION
> +          # Generate your secrets with
> +          # `nix-build -A pds.passthru.generateSecrets && ./result/bin/generate-pds-secrets`
> +          # and use `environmentFiles` to not store secrets in your /nix/store

This is the complete wrong place to document this. This must all go into the module.

```suggestion
          # Snake oil testing credentials
```
