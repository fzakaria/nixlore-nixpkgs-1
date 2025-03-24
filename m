From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Mon, 24 Mar 2025 10:06:13 +0000
Message-ID: <391100.rc2009856805@nixpkgs.nixlore.dev>
In-Reply-To: <391100.rc2008920437@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev> <391100.rc2008920437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#discussion_r2009856805
X-GitHub-Login: bengsparks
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

`deps-dir` is expected to a folder in which `rabbitmq_codegen` lies, which makes it all the more odd that `rabbitmq-codegen = "${rabbitmq-server.src}/deps` causes the build process to fail.
