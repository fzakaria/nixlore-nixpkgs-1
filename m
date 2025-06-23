From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Mon, 23 Jun 2025 16:32:11 +0000
Message-ID: <418861.rc2162024355@nixpkgs.nixlore.dev>
In-Reply-To: <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev> <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#discussion_r2162024355
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
> @@ -48,8 +54,8 @@ rustPlatform.buildRustPackage rec {
>      description = "Basic http server for hosting a folder fast and simply";
>      mainProgram = "httplz";
>      homepage = "https://github.com/thecoshman/http";
> -    changelog = "https://github.com/thecoshman/http/releases/tag/v${version}";
> +    changelog = "https://github.com/thecoshman/http/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/thecoshman/http/releases/tag/${finalAttrs.src.tag}";
```
