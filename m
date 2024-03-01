From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Fri, 01 Mar 2024 16:11:53 +0000
Message-ID: <291938.rc1509212713@nixpkgs.nixlore.dev>
In-Reply-To: <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1509212713
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -59,10 +63,22 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Test fails: These warnings break the build.
> +    "-W"
> +    "ignore::DeprecationWarning"
> +    "-W"
> +    "ignore::FutureWarning"

```suggestion
```
Could you please check again if these flags are needed?
I removed them, but no error was thrown.
