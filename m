From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlc: use finalAttrs
Date: Thu, 03 Apr 2025 05:54:31 +0000
Message-ID: <395666.rc2026255416@nixpkgs.nixlore.dev>
In-Reply-To: <395666.patch.f18f6fa1788f@nixpkgs.nixlore.dev>
References: <395666@nixpkgs.nixlore.dev> <395666.patch.f18f6fa1788f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395666#discussion_r2026255416
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
> @@ -8,17 +8,14 @@
> [...]
> -  inherit version;
> +  version = "1.28.0";
>  
>    src = fetchFromGitHub {
>      owner = "sqlc-dev";
>      repo = "sqlc";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
