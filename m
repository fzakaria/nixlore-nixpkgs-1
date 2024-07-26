From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wat: init at 0.1.2
Date: Fri, 26 Jul 2024 15:44:07 +0000
Message-ID: <330203.rc1693276518@nixpkgs.nixlore.dev>
In-Reply-To: <330203.patch.e31b67579830@nixpkgs.nixlore.dev>
References: <330203@nixpkgs.nixlore.dev> <330203.patch.e31b67579830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330203#discussion_r1693276518
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuclear/default.nix b/pkgs/development/python-modules/nuclear/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mock
> +    pydantic
> +    backoff
> +  ];
> +  pytestFlagsArray = [
> +    "tests"
> +    "--ignore tests/autocomplete/test_bash_install.py"
> +    "--ignore tests/sublog/test_context_logger.py"

During developing the merge request, one test fails unexpectedly - probably due to how the sandbox handles time zones. I do not have a deep understanding of this and would be happy for any help here.

The issue is described in detail here: https://github.com/igrek51/nuclear/issues/9

To trigger the issue, you have to delete `"--ignore tests/sublog/test_context_logger.py"` in the merge request.

Does anyone have any insights here? If not, I propose to leave it as it is and merge with this one test disabled.
