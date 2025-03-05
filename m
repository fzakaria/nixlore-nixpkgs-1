From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Wed, 05 Mar 2025 01:55:23 +0000
Message-ID: <382125.rc1980542529@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1980542529
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -363,6 +373,9 @@ let
>          ++ nativeBuildInputs
>          ++ build-system;
>  
> +      # pythonRelaxBuildDepsHook expects attrs in JSON
> +      __structuredAttrs = relaxBuildDeps;
> +

As stated in a previous review, dytamic change of __structuredAttrs based on other flags would be surprising.

Now that we have the error message, let's remove these lines.

```suggestion
```
