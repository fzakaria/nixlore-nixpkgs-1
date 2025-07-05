From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portfolio_rs: init at 0.6.0
Date: Sat, 05 Jul 2025 14:40:29 +0000
Message-ID: <422709.rc2187338723@nixpkgs.nixlore.dev>
In-Reply-To: <422709.patch.8fcdda901ef7@nixpkgs.nixlore.dev>
References: <422709@nixpkgs.nixlore.dev> <422709.patch.8fcdda901ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422709#discussion_r2187338723
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "portfolio_rs";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MarkusZoppelt";
> +    repo = "portfolio_rs";
> +    rev = "v0.2.1";

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "portfolio_rs";
  version = "0.2.1";

  src = fetchFromGitHub {
    owner = "MarkusZoppelt";
    repo = "portfolio_rs";
    tag = "v${finalAttrs.version}";
```
