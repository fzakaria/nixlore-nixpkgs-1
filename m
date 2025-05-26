From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 26 May 2025 06:11:21 +0000
Message-ID: <388656.rc2106589811@nixpkgs.nixlore.dev>
In-Reply-To: <388656.rc2083290786@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.rc2083290786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r2106589811
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "trawl";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandptel";
> +    repo = "trawl";
> +    rev = "derivation";

should it be something like this
```nix
rustPlatform.buildRustPackage {
  pname = "trawl";
  version = "0.2.5";

  src = fetchFromGitHub {
    owner = "regolith-linux";
    repo = "trawl";
    rev = "v${version}";
    hash = "sha256-QXUOh73N1lcvnWlRdqtyMioJSVTxVhLVliyzArVRaVc=";
  };
```

but not using rec causes `error: undefined variable 'version'`. And am I using finalAttrs correctly?

```nix
rustPlatform.buildRustPackage(finalAttrs: {
  pname = "trawl";
  version = "0.2.5";

  src = fetchFromGitHub {
    owner = "regolith-linux";
    repo = "trawl";
    rev = "v${finalAttrs.version}";
    hash = "sha256-QXUOh73N1lcvnWlRdqtyMioJSVTxVhLVliyzArVRaVc=";
  };
```
error : ` error: expected a set but found a function: «lambda @ /nix/store/xdrk059c1172pk2pm7211mygghmav0n0-source/packages/trawl.nix:8:31»`
