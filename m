From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: init at 1.0.3
Date: Sat, 04 May 2024 10:29:55 +0000
Message-ID: <308567.rc1589955316@nixpkgs.nixlore.dev>
In-Reply-To: <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
References: <308567@nixpkgs.nixlore.dev> <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308567#discussion_r1589955316
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "svenstaro";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MDkyJAVNpCaAomAEweYrQeQWtil8bYo34ko9rAu+VBU=";
> +  };
> +

I suggest adding `darwin.apple_sdk.frameworks.Security` to buildInputs to build it in *-darwin. It failed to build without Security in aarch64-darwin, but I added the following then it succeeded.

```suggestion

  buildInputs = lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];

```
