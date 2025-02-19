From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stig: fix evaluation dropping check dependency `python3Packages.asynctest`
Date: Wed, 19 Feb 2025 21:00:32 +0000
Message-ID: <383465.rc1962366838@nixpkgs.nixlore.dev>
In-Reply-To: <383465.patch.14fc7a902080@nixpkgs.nixlore.dev>
References: <383465@nixpkgs.nixlore.dev> <383465.patch.14fc7a902080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383465#discussion_r1962366838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stig/package.nix b/pkgs/by-name/st/stig/package.nix
> @@ -30,27 +30,7 @@ python310Packages.buildPythonApplication rec {
> [...]
> -    # reproduce the issue unfortunately.
> -    "tests/client_test/aiotransmission_test/api_settings_test.py"
> -  ];
> -  disabledTests = [
> -    # Another failure with similar circumstances to the above
> -    "test_candidates_are_sorted_case_insensitively"
> -  ];
> +  doCheck = false;

Please add a comment with the reason.
