From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: don't print full binary path in help message
Date: Mon, 12 Feb 2024 14:35:35 +0000
Message-ID: <288256.rc1486270913@nixpkgs.nixlore.dev>
In-Reply-To: <288256.rc1486181253@nixpkgs.nixlore.dev>
References: <288256@nixpkgs.nixlore.dev> <288256.rc1486181253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288256#discussion_r1486270913
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -21,6 +22,8 @@ python3Packages.buildPythonApplication rec {
>        --replace 'tabulate==0.8.10' 'tabulate'
>      substituteInPlace setup.py \
>        --replace 'setuptools_scm<6.0' 'setuptools_scm'
> +    substituteInPlace b2/console_tool.py \
> +      --replace 'import sys' 'import sys; sys.argv[0]="${execName}"'

Thanks, that looks like a much better solution.

I don't have any objections to carrying this patch in nixpkgs for a while.
