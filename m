From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 14:59:17 +0000
Message-ID: <265845.rc1385059422@nixpkgs.nixlore.dev>
In-Reply-To: <265845@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385059422
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack/default.nix b/pkgs/development/python-modules/haystack/default.nix
> @@ -0,0 +1,307 @@
> [...]
> +    weaviate = [
> +      weaviate-client
> +    ];
> +  };
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

```suggestion
  env.HOME = "$(mktemp -d)";
```
This environment variable is needed for pythonImportsCheck, but preCheck is not executed because `doCheck = false`.
