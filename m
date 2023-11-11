From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sat, 11 Nov 2023 18:07:26 +0000
Message-ID: <265375.rc1390263192@nixpkgs.nixlore.dev>
In-Reply-To: <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390263192
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/editable-install-hook.sh b/pkgs/development/interpreters/python/hooks/editable-install-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +
> +      source "${venvDir}/bin/activate"
> +      runHook postVenvCreation
> +    fi
> +
> +    echo "Executing pip install -e ."
> +    # use `python3` to use the python hooked up to the activated venv
> +    eval "python3 -m pip install -e . --no-build-isolation >&2"

1 The previous hook was using @pythonInterpreter@ ftom what I see. I think the interpreter still respected the venv when that was relevant because of the env variables set up by bin/activate. Is there an argument for changing this behaviour?
2 Are there any circumstances where the new approach could potentially result in loading the old (manylinux) libc first, thus making it impossible to use (native) dependencies from nixpkgs in the same process?

Edit: e.g. fhs environment and something overwriting bin/python, if that's possible at all
