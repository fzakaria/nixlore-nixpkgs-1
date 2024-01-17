From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioccheck: fix build
Date: Wed, 17 Jan 2024 21:42:33 +0000
Message-ID: <281457.rc1456518002@nixpkgs.nixlore.dev>
In-Reply-To: <281457.rc1456483718@nixpkgs.nixlore.dev>
References: <281457@nixpkgs.nixlore.dev> <281457.rc1456483718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281457#discussion_r1456518002
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ioccheck/default.nix b/pkgs/tools/security/ioccheck/default.nix
> @@ -49,6 +46,15 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = with py.pkgs; [
>      poetry-core
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [

They were also relaxed before, just in `postPatch`. I'm only adding pyfiglet which previously caused the build to fail.
