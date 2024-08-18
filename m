From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Sun, 18 Aug 2024 13:46:58 +0000
Message-ID: <311171.rc1720981748@nixpkgs.nixlore.dev>
In-Reply-To: <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev> <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#discussion_r1720981748
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
> @@ -1,39 +1,101 @@
> [...]
> +    hash = "sha256-v+3/2IUslQOySxFDYgTBWJIDnyjbU2RPdpfLcIkEtgQ=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config cmake flex ];
> +  pythonic = fetchFromGitHub {
> +    owner = "cvc5";
> +    repo = "cvc5_pythonic_api";
> +    rev = "0bb7f092113e3b933dcd61b0959f3e9be9638109";

How do you propose to manage the version of this?

I suggest trying to synchronize it from the version specified in https://github.com/cvc5/cvc5/blob/887ecb98a2dd682c19888cde3789871b3dc158fe/cmake/FindCVC5PythonicAPI.cmake#L37. Actually _extracting_ it from there (thus daisy-chaining the two `fetchFromGitHub`s somehow) would be quite painful, but you might be able to add a line that checks the fetched version corresponds with the version expected in `FindCVC5PythonicAPI.cmake` and abort if not, prompting the updater to bump the fetched version.
