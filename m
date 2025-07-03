From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: 0.20.3 -> 0.21.0
Date: Thu, 03 Jul 2025 11:59:11 +0000
Message-ID: <416446.rc2182605494@nixpkgs.nixlore.dev>
In-Reply-To: <416446.patch.7835da5393b3@nixpkgs.nixlore.dev>
References: <416446@nixpkgs.nixlore.dev> <416446.patch.7835da5393b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416446#discussion_r2182605494
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -47,6 +49,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> +    setuptools

I cannot see `setuptools` listed in the [declared dependencies for this package](https://github.com/blue-yonder/tsfresh/blob/a15b8fa2a024714f4fa29f129e86a47d201101c6/setup.cfg#L36), so I rather suspect that it's only needed as a tool while building the package. In that case, I think it's more idiomatic to pass it in as

```nix
  build-system = [ setuptools ];
```
