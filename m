From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.rbtools: fix
Date: Sun, 08 Jun 2025 03:30:46 +0000
Message-ID: <414886.rc2134375956@nixpkgs.nixlore.dev>
In-Reply-To: <414886.patch.ecfff3680244@nixpkgs.nixlore.dev>
References: <414886@nixpkgs.nixlore.dev> <414886.patch.ecfff3680244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414886#discussion_r2134375956
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
> @@ -1,43 +1,77 @@
> [...]
>    ];
>  
> -  # The kgb test dependency is not in nixpkgs
> -  doCheck = false;
> +  disabledTestPaths = [
> +    "rbtools/utils/tests/test_repository.py" # kgb.errors.ExistingSpyError
> +    "rbtools/clients/tests/test_svn.py" # AttributeError: 'SVNClientTests' object has no attribute 'new_file_diff_ori...
> +    "rbtools/diffs/tests/test_apple_diff_tool.py::AppleDiffToolTests::test_run_diff_file_with_text_differences" # AssertionError

could you elaborate on these test errors? Instead of just _what_ the failures are, _why_ are they okay to ignore?
