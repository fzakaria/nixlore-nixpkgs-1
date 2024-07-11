From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownlint-cli2: 0.9.0 -> 0.13.0
Date: Thu, 11 Jul 2024 08:47:46 +0000
Message-ID: <317966.rc1673646108@nixpkgs.nixlore.dev>
In-Reply-To: <317966.patch.9f87bb6e5b9f@nixpkgs.nixlore.dev>
References: <317966@nixpkgs.nixlore.dev> <317966.patch.9f87bb6e5b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317966#discussion_r1673646108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markdownlint-cli2/default.nix b/pkgs/tools/text/markdownlint-cli2/default.nix
> @@ -1,32 +1,56 @@
> [...]
> +    smoke = runCommand "${finalAttrs.pname}-test" { nativeBuildInputs = [ markdownlint-cli2 ]; } ''
> +      markdownlint-cli2 ${markdownlint-cli2}/share/doc/markdownlint-cli2/README.md > $out
> +    '';
> +  };
>  
>    meta = {
> -    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/${src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${finalAttrs.version}/CHANGELOG.md";
```
