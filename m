From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wsnsimpy: drop
Date: Tue, 01 Apr 2025 22:58:55 +0000
Message-ID: <395221.rc2023780825@nixpkgs.nixlore.dev>
In-Reply-To: <395221.patch.4da503af1a40@nixpkgs.nixlore.dev>
References: <395221@nixpkgs.nixlore.dev> <395221.patch.4da503af1a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395221#discussion_r2023780825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -21,22 +23,39 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  disabledTests =
> +    lib.optionals (pythonAtLeast "3.13") [
> +      # Failing on python >= 3.13
> +      "test_exception_chaining"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
nit
