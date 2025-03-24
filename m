From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.thelounge-*: drop
Date: Mon, 24 Mar 2025 03:58:09 +0000
Message-ID: <389425.c2746819264@nixpkgs.nixlore.dev>
In-Reply-To: <389425@nixpkgs.nixlore.dev>
References: <389425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389425#issuecomment-2746819264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, this seems to have broken postcss-cli:
```
trying https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.25.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4246k  100 4246k    0     0  3381k      0  0:00:01  0:00:01 --:--:-- 3380k
error: hash mismatch in fixed-output derivation '/nix/store/5pf4yg3grgzwqcjf0s1gy8lf9zh7qjdl-linux-x64-0.25.1.tgz.drv':
        likely URL: https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.25.1.tgz
         specified: sha512-9yl91rHw/cpwMCNytUDxwj2XjFpxML0y9HAOH9pNVQDpQrBxHy01Dx+vaMu0N1CKa/RzBD2hB4u//nfc+Sd3Cw==
            got:    sha512-xbfUhu/gnvSEg+EGovRc+kjBAkrvtk38RlerAzQxvMzlB4fXpCFCeUAYzJvrnhFtdeyVCDANSjJvOvGYoeKzFA==
error: 1 dependencies of derivation '/nix/store/ypcyrc6mxydrzd95v09bifxdy7zqnp6d-postcss-cli-11.0.1.drv' failed to build
```
This hash is defined in `pkgs/development/node-packages/overrides.nix`.
@natsukium introduced it in https://github.com/NixOS/nixpkgs/pull/317229.
Please repackage using `buildNpmPackage` if postcss-cli is still needed: https://github.com/NixOS/nixpkgs/issues/229475
Otherwise I suggest we remove the package since even if I fixed it, it would break again with the next run of `pkgs/development/node-packages/generate.sh`.
cc @rileyinman who added the package in https://github.com/NixOS/nixpkgs/pull/68171
cc @Luflosi who is listed as maintainer
