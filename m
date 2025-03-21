From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqfmt: init at 0-unstable-2024-08-15
Date: Fri, 21 Mar 2025 15:25:51 +0000
Message-ID: <391798.rc2007821762@nixpkgs.nixlore.dev>
In-Reply-To: <391798.patch.2a10d4d6729b@nixpkgs.nixlore.dev>
References: <391798@nixpkgs.nixlore.dev> <391798.patch.2a10d4d6729b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391798#discussion_r2007821762
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jqfmt/package.nix b/pkgs/by-name/jq/jqfmt/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "jqfmt";
> +    rev = "8fc6f864c295e6bd6b08f36f503b3d809270da61";
> +    hash = "sha256-tvFp1SJeosJdCHs3c+vceBfacypJc/aFYSj55mBfkB8=";
> +  };
> +
> +  vendorHash = "sha256-avpZSgQKFZxLmYGj+2Gi+wSDHnAgF0/hyp4HtoQ0ZCo=";
> +
> +  passthru.updateScript = unstableGitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
```

`unstableGitUpdater` doesn't seem to update the `vendorHash`
