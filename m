From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: simplify handling of some *Phases in setup hooks
Date: Sat, 07 Dec 2024 05:29:56 +0000
Message-ID: <360450.rc1874325021@nixpkgs.nixlore.dev>
In-Reply-To: <360450.patch.54f045716d34@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev> <360450.patch.54f045716d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450#discussion_r1874325021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/setup-hook.sh b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
> @@ -12,21 +12,5 @@ pytestForkedHook() {
> [...]
> -        appendToVar preDistPhases $_preDistPhases
> -        unset _preDistPhases
> -    else
> -        appendToVar preDistPhases pytestForkedHook
> -    fi
> -fi
> +# pytestCheckHook runs as a preDistPhase, make sure we hook **before** that.
> +postInstallCheckHooks+=(pytestForkedHook)

Can't we keep
```suggestion
if [ -z "${dontUsePytestForked-}" ] && [ -z "${dontUsePytestCheck-}" ]; then
    postInstallCheckHooks+=(pytestForkedHook)
fi
```
?
