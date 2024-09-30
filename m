From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Mon, 30 Sep 2024 18:49:34 +0000
Message-ID: <339059.rc1781600028@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1781600028
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  version = "4.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ente-io";
> +    repo = "ente";
> +    rev = "auth-v${version}";
> +    hash = "sha256-O3Q3+0fOBQBMc+E1FxzhsnvwTO/9UPTs/cmKK0Tiavc=";
> +  };

```suggestion
    sparseCheckout = [ "auth" ];
  };
```

I forgot in my last review:
This can wait for a later PR but adding sparse checkout reduces size from ~150MB to ~25MB.
