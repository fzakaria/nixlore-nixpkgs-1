From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sat, 11 Nov 2023 21:52:00 +0000
Message-ID: <265375.rc1390290776@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1390263192@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1390263192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1390290776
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

Questiob: can thw interpreter in the venv be overwritten?
