From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Wed, 09 Jul 2025 03:43:41 +0000
Message-ID: <423686.rc2193939182@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2193939182
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  stdenvNoCC,
> +  nodejs-slim_22,
> +  pnpm_10,
> +  jq,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
There's job getting done to make it finalAttrs propagate earlier than rec, thus it's currently preferred
