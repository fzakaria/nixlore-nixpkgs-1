From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 12:15:08 +0000
Message-ID: <347194.rc1818076026@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818076026
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh b/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh
> @@ -21,4 +24,4 @@ EOF
>      echo "Finished executing pythonOutputDistPhase"
>  }
>  
> -preFixupPhases+=" pythonOutputDistPhase"

This confuses me. Why are we still using `+=" ..."` string concatenation for `Phases` at all? It seems like all hooks use `xxxHooks+=(...)` array syntax already, so maybe we should just do the same for `Phases` separately? Seems to be only `preFixupPhases` in ~8 files right now.
