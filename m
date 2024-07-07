From: "goproslowyo" <goproslowyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-agent: Add missing cython dependency
Date: Sun, 07 Jul 2024 22:44:34 +0000
Message-ID: <325182.rc1667779669@nixpkgs.nixlore.dev>
In-Reply-To: <325182.rc1667634792@nixpkgs.nixlore.dev>
References: <325182@nixpkgs.nixlore.dev> <325182.rc1667634792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325182#discussion_r1667779669
X-GitHub-Login: goproslowyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -52,7 +52,7 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools ];
> +  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools cython ];

Hi @natsukium, adding `nativeBuildInputs = with python3Packages; [ cython ];` in either the lib-agent or onlykey-agent packages set sections fails to resolve the issue. 
`nativeBuildInputs` doesn't seem to work to stop `onlykey-agent` from crashing from a missing `cython` dependency [(stacktrace here)](https://github.com/NixOS/nixpkgs/pull/325182#issue-2393901208).

Either way, I think moving it to lib-agent's `propagatedBuildInputs` section makes more sense since based on the stack trace provided it would seem as if it's `libagent` that is depending on `cython` at runtime.

I'll make that commit and push it up.
