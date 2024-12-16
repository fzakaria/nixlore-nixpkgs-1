From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Mon, 16 Dec 2024 02:04:41 +0000
Message-ID: <364141.rc1886036753@nixpkgs.nixlore.dev>
In-Reply-To: <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1886036753
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "opener";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "superbrothers";
> +    repo = "opener";
> +    rev = "refs/tags/v${version}";

```suggestion
let 
  version = "0.1.5";
in
buildGoModule {
  pname = "opener";
  inherit version;

  src = fetchFromGitHub {
    owner = "superbrothers";
    repo = "opener";
    rev = "refs/tags/v${version}";
```
I would do it like that, but that's a mostly personal nit. See https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370 for a comparison.
