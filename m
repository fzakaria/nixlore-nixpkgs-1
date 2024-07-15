From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Mon, 15 Jul 2024 03:25:59 +0000
Message-ID: <326199.rc1677282038@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1677255589@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1677255589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1677282038
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -1,45 +1,47 @@
> [...]
> -    "test_findall_multiple"
> -  ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
>    pythonImportsCheck = [ "dendropy" ];
>  
> -  meta = with lib; {
> +  env.DENDROPY_PAUP_EXECUTABLE_PATH = if paupIntegration then lib.getExe paup else "NONE";

> In any case, paup is marked as unfree, so our CI will not run the test either.

There are four tests that test PAUP integration. They are disabled when `DENDROPY_PAUP_EXECUTABLE_PATH` is set to `NONE`. They are *not* disabled when the `DENDROPY_PAUP_EXECUTABLE_PATH` environment variable is not set. Then, dendropy just assumes that PAUP is in the `PATH`.

Specifically, those tests are:

"test_basic_split_count_with_incorrect_rootings_raises_error"
"test_basic_split_count_with_incorrect_weight_treatment_raises_error"
"test_basic_split_counting_under_different_rootings"
"test_group1"

These tests used to be disabled. However, I changed this so that those tests *can* be run if PAUP is enabled.

Also worth noting: the author of PAUP has plans to make it open-source later this year.
