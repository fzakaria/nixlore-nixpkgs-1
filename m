From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 14:10:19 +0000
Message-ID: <406847.rc2330383005@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330383005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
> @@ -0,0 +1,181 @@
> [...]
> +    region = "us-east-1";
> +    # Please use agenix or sops-nix to store a secret file containing
> +    # your desired minio root user and password.
> +    #
> +    # MINIO_ROOT_USER=your_root_user
> +    # MINIO_ROOT_PASSWORD=a_randomly_generated_long_password
> +    rootCredentialsFile = "/run/secrets/minio-credentials-full";
> +  };

```suggestion
  services.minio = {
    enable = true;
    # ente's config must match this region!
    region = "us-east-1";
    # Please use a file, agenix or sops-nix to store securely your root user password!
    # MINIO_ROOT_USER=your_root_user
    # MINIO_ROOT_PASSWORD=a_randomly_generated_long_password
    rootCredentialsFile = "/run/secrets/minio-credentials-full";
  };
```
