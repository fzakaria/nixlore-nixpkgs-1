From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinfoil-cli: init at 0.0.11
Date: Mon, 07 Apr 2025 20:37:38 +0000
Message-ID: <391189.rc2031973416@nixpkgs.nixlore.dev>
In-Reply-To: <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
References: <391189@nixpkgs.nixlore.dev> <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391189#discussion_r2031973416
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "tinfoil-cli";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "tinfoilsh";
> +    repo = "tinfoil-cli";
> +    tag = "v${version}";

could use finalAttrs
```suggestion
buildGoModule (finalAttrs: {
  pname = "tinfoil-cli";
  version = "0.0.8";

  src = fetchFromGitHub {
    owner = "tinfoilsh";
    repo = "tinfoil-cli";
    tag = "v${finalAttrs.version}";
```
