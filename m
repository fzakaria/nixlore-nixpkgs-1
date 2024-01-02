From: "running-grass" <running-grass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Tue, 02 Jan 2024 06:51:17 +0000
Message-ID: <278201.rc1439189167@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1439185602@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1439185602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1439189167
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Exafunction";
> +    repo = "codeium.el";
> +    rev = "1.6.13";
> +    hash = "sha256-CjT21GhryO8/iM0Uzm/s/I32WqVo4M3tSlHC06iEDXA=";
> +  };
> +
> +  buildInputs = [ pkgs.codeium ];

Yes, I have tried it. but I got a error.

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'emacs-codeium-1.6.13'
         whose name attribute is located at /home/grass/workspace/forks/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'emacs-codeium-1.6.13'

         at /home/grass/workspace/forks/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: infinite recursion encountered

       at «none»:0: (source not available)
```


I'm not sure why, so I didn't do it.


I guess it's because it overlaps with the top-level package name, If you could help me, that would be even better
