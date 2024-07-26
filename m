From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wat: init at 0.1.2
Date: Fri, 26 Jul 2024 23:33:31 +0000
Message-ID: <330203.rc1693690244@nixpkgs.nixlore.dev>
In-Reply-To: <330203.rc1693276518@nixpkgs.nixlore.dev>
References: <330203@nixpkgs.nixlore.dev> <330203.rc1693276518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330203#discussion_r1693690244
X-GitHub-Login: pbsds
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

It seems the test doesn't expect a trailing `Z` in the datetime. Perhaps this is locale dependent. Try something like
```nix
preCheck = ''
  export LC_ALL=C
'';
```
