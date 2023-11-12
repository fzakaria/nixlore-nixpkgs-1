From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 02:03:45 +0000
Message-ID: <265375.rc1390316928@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1390263192@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1390263192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390316928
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

Then you will have to delete the venv and let it be re-created. I am somewhat ambivalent about this solution of using a venv but it does seem better than allowing `$TEMP` to be filled up with dozens of random installs like `setuptoolsShellHook`. That does get cleaned up semi-regularly by the system though.

Do you think we should switch back to using a temporary directory? That would solve all these concerns here and the stuff with `venvDir` too. I would be okay with that.
