From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 23:17:47 +0000
Message-ID: <386513.rc1996416258@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1996338574@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1996338574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996416258
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,115 @@ when a package may need many items disabled to run the test suite.
> [...]
> +    "upload"
>      "download"
> -    "update"
>    ];
>  
> -  disabledTestPaths = [
> -    "tests/test_failing.py"
> +  # Blacklist tests by test marks.

I haven't found a real-world example, but specifying `enabledTestMarks` is likely to exclude most of the tests otherwise included.

Still, it is occationally practical to include only a small part of the tests. I just cannot come up with a value that goes well with other attributes values specifed here. (We won't need heavy selections when only a few tests are enabled.)
