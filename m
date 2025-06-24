From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: init at 1.7.2.post1
Date: Tue, 24 Jun 2025 23:57:39 +0000
Message-ID: <412838.rc2165157564@nixpkgs.nixlore.dev>
In-Reply-To: <412838.patch.fd636882374c@nixpkgs.nixlore.dev>
References: <412838@nixpkgs.nixlore.dev> <412838.patch.fd636882374c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412838#discussion_r2165157564
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +            url = "https://developer.download.nvidia.cn/compute/mathdx/License.txt";
> +          }
> +        )
> +
> +        # Some of the libmathdx routines were written by or derived
> +        # from code written by Meta Platforms, Inc. and affiliates and
> +        # are subject to the BSD License.
> +        bsd

```
nix-repl> lib.licenses.bsd
error:
       … while evaluating the attribute 'licenses.bsd'
         at /nixos/master/lib/default.nix:76:7:
           75|       # constants
           76|       licenses = callLibs ./licenses.nix;
             |       ^
           77|       sourceTypes = callLibs ./source-types.nix;

       error: attribute 'bsd' missing
       at «string»:1:14:
            1| lib.licenses.bsd
             |              ^
       Did you mean one of bsd0, bsd1, bsd2, bsd3 or amd?
```

That is not a valid license specifier.
