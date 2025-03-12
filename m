From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 13:36:57 +0000
Message-ID: <386513.rc1991522102@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1991409787@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1991409787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991522102
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,54 +1250,43 @@ when a package may need many items disabled to run the test suite.
> [...]
> -    # touches network
> -    "download"
> -    "update"
> -  ];
> -
> -  disabledTestPaths = [
> -    "tests/test_failing.py"
> -  ];

The original example emphasize the transition from using `pytest` command inside `checkPhase` (`installCheckPhase`) to `pytestCheckHook` and is coupled to the historical implementation of the hook. Let me add a new one exclusively for `pytestCheckHook`.
