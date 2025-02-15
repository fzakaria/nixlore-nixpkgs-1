From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Sat, 15 Feb 2025 15:57:16 +0000
Message-ID: <382125.rc1957144142@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1957144142
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -221,6 +222,7 @@ let
>          else
>            "setuptools";
>  
> +      relaxBuildDeps = finalAttrs ? pythonRelaxBuildDeps || finalAttrs ? pythonRemoveBuildDeps;

People would try to opt out this hook by overriding, and I hope the update would be `{ pythonRelaxDeps = [ ]; }` instead of `{ pythonRelaxDeps = null; }`.

```suggestion
      relaxBuildDeps = finalAttrs.pythonRelaxBuildDeps or [ ] != [ ] || finalAttrs.pythonRemoveBuildDeps or [ ] != [ ];
```
