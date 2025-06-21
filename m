From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-distributed-owners: init at 0.1.11
Date: Sat, 21 Jun 2025 08:18:38 +0000
Message-ID: <418605.rc2159975380@nixpkgs.nixlore.dev>
In-Reply-To: <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev> <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605#discussion_r2159975380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-distributed-owners/package.nix b/pkgs/by-name/gi/github-distributed-owners/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "github-distributed-owners";
> +  version = "0.1.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "andrewring";
> +    repo = "github-distributed-owners";
> +    rev = "v${version}";

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "github-distributed-owners";
  version = "0.1.11";

  src = fetchFromGitHub {
    owner = "andrewring";
    repo = "github-distributed-owners";
    tag = "v${finalAttrs.version}";
```
