From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.53.2, terragrunt: 0.75.10 -> 0.76.1
Date: Mon, 17 Mar 2025 18:51:46 +0000
Message-ID: <389836.rc1999419387@nixpkgs.nixlore.dev>
In-Reply-To: <389836.rc1997247830@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev> <389836.rc1997247830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836#discussion_r1999419387
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
> @@ -1,69 +1,89 @@
> [...]
> -
> -      touch $out
> -    '';
> +    generateMock =
> +      runCommand "${pname}-test"
> +        {
> +          nativeBuildInputs = [ go-mockery ];
> +          buildInputs = [ go_1_24 ];

I should have read the PR more carefully, thank you for linking to the proposal as well. I'm still not sure what this means to PRs like this one though. `terragrunt` isn't a toolchain application, so it has no inherent need to rely on specific Go toolchains.

My question therefore still stands: do we expect to always depend on a specific Go version to unbreak a package immediately, and then later revert that change? If I understand the proposal correctly, we want to upgrade the overall Go version in `nixpkgs` as soon as a new one comes out. 
> Toolchain (the `go` package) and builder (`buildGoModule`) are upgraded to the latest minor release of Go as soon as it is released.

Meaning a PR like this that pins it to eg., `go_1_24` wouldn't really be necessary then. If you need a hot fix you can probably just do it with an overlay, and the repo as a whole can move at a slightly slower cadence.
