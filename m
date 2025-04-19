From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 20:05:50 +0000
Message-ID: <395576.rc2051570620@nixpkgs.nixlore.dev>
In-Reply-To: <395576.patch.bccab8b1c7e0@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.patch.bccab8b1c7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051570620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
> @@ -2,39 +2,46 @@
> [...]
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "postgres-lsp";
> -  version = "0-unstable-2024-03-24";
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "supabase";

This fails to build, because you forgot to adjust the `owner`.

```suggestion
    owner = "supabase-community";
```
