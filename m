From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Sun, 03 Aug 2025 23:22:54 +0000
Message-ID: <423686.rc2250179916@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2250179916
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "turborepo-remote-cache";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-IBydX1+rPgFfgdov7pjUI7gyHBRXColcDaBOmzNNog8=";
> +  };
> +
> +  pnpmDeps = pnpm_10.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-NlHQ3eJYFvZTGLzfDJPsBVlpMXOTeWdaTUukQQdLA+0=";

Please rebase to master and set this, otherwise the package would fail to build upon merging.

```suggestion
    fetcherVersion = 1;
    hash = "sha256-NlHQ3eJYFvZTGLzfDJPsBVlpMXOTeWdaTUukQQdLA+0=";
```
