From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numbat: 1.6.3 -> 1.7.0
Date: Sat, 04 Nov 2023 01:27:02 +0000
Message-ID: <265345.rc1382309791@nixpkgs.nixlore.dev>
In-Reply-To: <265345.rc1382276632@nixpkgs.nixlore.dev>
References: <265345@nixpkgs.nixlore.dev> <265345.rc1382276632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265345#discussion_r1382309791
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -1,27 +1,33 @@
> [...]
> -  cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
> +  cargoHash = "sha256-skCvIMz50GqveyawVHicpEqMknvZuYNvp1u+gW4wG8A=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  passthru.tests.version = testers.testVersion {

That's right, testVersion actually executes `${mainProgram} --version` or something and checks whether the stdout contains the correct version.

https://github.com/NixOS/nixpkgs/blob/38f6bf6c9cad76b8128c914d8818150d4a28e781/pkgs/build-support/testers/default.nix#L56-L78

You can check on local machine with the following command.
```sh
$ nix-build -A numbat.tests

checking outputs of '/nix/store/yf41i4sh2nkhv1j7pmvzlyvbi79klgns-numbat-1.7.0-test-version.drv'...
numbat 1.7.0
/nix/store/r7h5n8ywyxw5jp95wg6jh8xwvzjsg57g-numbat-1.7.0-test-version
```
