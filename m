From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 13:10:52 +0000
Message-ID: <423741.rc2194999365@nixpkgs.nixlore.dev>
In-Reply-To: <423741.patch.93b8f2e320e0@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.patch.93b8f2e320e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2194999365
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Socket and port monitoring tool";
> +    homepage = "https://github.com/theopfr/somo";
> +    changelog = "https://github.com/theopfr/somo/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/theopfr/somo/blob/v${finalAttrs.version}/CHANGELOG.md";
```

Please don't use `finalAttrs.src` here since this would break when overriding the `src` attribute with something that doesn't have a `tag` (e.g. a local path).
