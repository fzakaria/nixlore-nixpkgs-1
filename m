From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 04 Aug 2025 20:35:37 +0000
Message-ID: <423686.rc2252531122@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2252531122
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/ducktors/turborepo-remote-cache";
> +    description = "This project is an open-source implementation of the Turborepo custom remote cache server.";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ humemm ];

This should be set to the name of the binary

```suggestion
    mainProgram = "turborepo-remote-cache";
    maintainers = with lib.maintainers; [ humemm ];
```
