From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 17:19:09 +0000
Message-ID: <277116.rc1465296913@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465296913
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rcp";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wykurz";
> +    repo = pname;

Nit (as this only really matters when using `stdenv.mkDerivation` with the `finalAttribute` pattern):
```suggestion
    repo = "rcp";
```
