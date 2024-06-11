From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.langchain-community: 0.2.1 -> 0.2.4
Date: Tue, 11 Jun 2024 13:59:12 +0000
Message-ID: <318786.rc1634946845@nixpkgs.nixlore.dev>
In-Reply-To: <318786.patch.8963ddcbfdb0@nixpkgs.nixlore.dev>
References: <318786@nixpkgs.nixlore.dev> <318786.patch.8963ddcbfdb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318786#discussion_r1634946845
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -71,6 +71,11 @@ buildPythonPackage rec {
>  
>    pytestFlagsArray = [ "tests/unit_tests" ];
>  
> +  disabledTests = [
> +    "test_config_traceable_handoff"
> +    "test_config_traceable_async_handoff"
> +  ];

Please leave a comment as to why we need to disable these tests.

> By default we enable tests. Make sure the tests are found and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.
https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines
