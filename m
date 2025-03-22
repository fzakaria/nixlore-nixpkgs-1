From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Sat, 22 Mar 2025 21:06:35 +0000
Message-ID: <391100.rc2008920437@nixpkgs.nixlore.dev>
In-Reply-To: <391100.patch.132b7096ae66@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev> <391100.patch.132b7096ae66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#discussion_r2008920437
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rabbitmq-java-client/default.nix b/pkgs/development/libraries/rabbitmq-java-client/default.nix
> @@ -1,52 +1,67 @@
> [...]
> +      path = fetchFromGitHub {
> +        owner = "rabbitmq";
> +        repo = "rabbitmq-codegen";
> +        tag = "v3.8.10-beta.1";
> +        hash = "sha256-rVA6zGnkzpFDUi5QkRHCA2wIg4Z96XW8XGqxYQycTms=";
> +      };
> +    }
> +  ];

A `linkFarm` is unnecessary here; using the `fetchFromGitHub` derivation directly works just as well and is less complex.

**Additionally**, the rabbitmq-codegen repository has been archived, with the content being moved into the main rabbitmq-server repository:
> This was migrated to https://github.com/rabbitmq/rabbitmq-server

```suggestion
  rabbitmq-codegen = "${rabbitmq-server.src}/deps/rabbitmq_codegen";
```
