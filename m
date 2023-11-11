From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sat, 11 Nov 2023 18:39:41 +0000
Message-ID: <265375.rc1390268692@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1390263192@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1390263192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390268692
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

I'm not sure there's any wrapper, I think it's just that the python3 in the store tries to install to the site packages adjacent to itself, which is in the store, and same with the one in the venv. Activation of a venv doesn't set `PYTHONHOME`.

I don't see how there could be confusion about which python3 is being invoked, PATH will have the one in the venv first. I developed and tested all this on an FHS distro with Nix installed and it worked fine.
