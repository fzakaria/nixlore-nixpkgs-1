From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.hypothesis: disable failing tests
Date: Sat, 23 Mar 2024 03:12:07 +0000
Message-ID: <298260.rc1536549044@nixpkgs.nixlore.dev>
In-Reply-To: <298260.rc1536547266@nixpkgs.nixlore.dev>
References: <298260@nixpkgs.nixlore.dev> <298260.rc1536547266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298260#discussion_r1536549044
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -79,6 +79,14 @@ buildPythonPackage rec {
> [...]
>  
> +  disabledTests = lib.optionals (pythonOlder "3.10") [
> +    # not sure why these tests fail with only 3.9
> +    # FileNotFoundError: [Errno 2] No such file or directory: 'git'
> +    "test_observability"
> +    "test_assume_has_status_reason"
> +    "test_observability_captures_stateful_reprs"
> +  ];

I'm not interested in mass-rebuild. Thanks.
