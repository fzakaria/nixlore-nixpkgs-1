From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Wed, 17 Apr 2024 03:50:48 +0000
Message-ID: <303764.rc1568179685@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1568179685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nixos-needsreboot";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "thefossguy";
> +    repo = "nixos-needsreboot";
> +    rev = "${version}";

```suggestion
    rev = version;
```
or
```suggestion
    rev = "refs/tags/${version}";
```
