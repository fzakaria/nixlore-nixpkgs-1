From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: init at 0.2.0
Date: Tue, 01 Jul 2025 14:16:07 +0000
Message-ID: <421426.rc2177726205@nixpkgs.nixlore.dev>
In-Reply-To: <421426.rc2177001764@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev> <421426.rc2177001764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426#discussion_r2177726205
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Qeir6tY0Ws1cgY6yIrESeK9XEdI7Um66HDCSelgtIDU=";
> +
> +  subPackages = [ "cmd/daemon" ];
> +
> +  postInstall = ''
> +    mv $out/bin/daemon $out/bin/jdd

Hmm, how would I use `GOFLAGS`? I tried putting it in, but I got this error:
```txt
mahyar@tiger nixpkgs % nix-build -A jdd
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'jdd-0.1.1'
         whose name attribute is located at /Users/mahyar/Documents/GitHub/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'GOFLAGS' of derivation 'jdd-0.1.1'
         at /Users/mahyar/Documents/GitHub/nixpkgs/pkgs/build-support/go/module.nix:230:7:
          229|
          230|       GOFLAGS =
             |       ^
          231|         GOFLAGS

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found a string: "-o bin/jdd"
```
