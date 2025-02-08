From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sat, 08 Feb 2025 09:41:57 +0000
Message-ID: <373247.rc1947552626@nixpkgs.nixlore.dev>
In-Reply-To: <373247.rc1921226806@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev> <373247.rc1921226806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247#discussion_r1947552626
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>    nativeCheckInputs = [ unittestCheckHook ];
>    disabled = pythonOlder "3.8";
>  
> +  preCheck = lib.optionalString stdenv.cc.isClang ''

It diverges because the replacement is only done sometimes, when it would be find for it to always happen.  Always doing it means it won't break if somebody didn't test the with a platform that satisfied the condition, making it more likely it will keep working in the future.

> Also, don't we have many conditionals aside from LLVM stuff which causes divergences?

Yes, Nixpkgs is a codebase which has been around for 20 years and as a result has some code in it which does not follow best practices.  This is not a justification to add more.
