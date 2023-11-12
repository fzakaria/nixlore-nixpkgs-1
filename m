From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:22:49 +0000
Message-ID: <265375.rc1390307272@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1390263192@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1390263192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390307272
X-GitHub-Login: tpwrules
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

Yes, that path is a symlink to `@pythonInterpreter@`.

This does compose properly with other Python packages too in shells. For example if your shell has `editableInstallHook`, the package you want to edit, and `python3.withPackages (p: [ <more packages> ])` then everything works as you'd expect: `python3` in the shell has access to all the packages because they are all in `PYTHONPATH`. If the three use different interpreters then funny things might happen but that wouldn't be the default case.
