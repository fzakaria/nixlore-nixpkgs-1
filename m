From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 29 Oct 2024 21:12:51 +0000
Message-ID: <347194.rc1821539247@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.9b07602c8e09@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.9b07602c8e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821539247
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
> @@ -1,17 +1,26 @@
> [...]
>  unittestCheckPhase() {
>      echo "Executing unittestCheckPhase"
>      runHook preCheck
>  
> -    eval "@pythonCheckInterpreter@ -m unittest discover $unittestFlagsArray"
> +    # shellcheck disable=SC2154
> +    echoCmd 'unittest flags' "${unittestFlagsArray[@]}"
> +    @pythonCheckInterpreter@ -m unittest discover "${unittestFlagsArray[@]}"

We should do the same as with pytest-check-hook here.
