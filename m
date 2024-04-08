From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Mon, 08 Apr 2024 13:56:15 +0000
Message-ID: <301730.rc1555891225@nixpkgs.nixlore.dev>
In-Reply-To: <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1555891225
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/luizcorreia/spectral-language-server";
> +    description = "Awesome Spectral JSON/YAML linter with OpenAPI/AsyncAPI support Spectral is a flexible object linter with out of the box support for OpenAPI v2 and v3, JSON Schema, and AsyncAPI.";
> +    maintainers = with maintainers; [ momeemt ];
> +    platforms = platforms.unix;

```suggestion
```
We don't need to set `meta.platforms` when we use `buildNpmPackage`.
The default value is set to be the same as nodejs meta.platforms.
https://github.com/NixOS/nixpkgs/blob/8dd60048ad1afb0319e6b2c5e72a3198f226b417/pkgs/build-support/node/build-npm-package/default.nix#L87
