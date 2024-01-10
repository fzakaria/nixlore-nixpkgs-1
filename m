From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Wed, 10 Jan 2024 23:07:29 +0000
Message-ID: <265375.rc1448088942@nixpkgs.nixlore.dev>
In-Reply-To: <265375.rc1398305040@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev> <265375.rc1398305040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#discussion_r1448088942
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/editable-install-hook.sh b/pkgs/development/interpreters/python/hooks/editable-install-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +    # We make a temporary directory to hold the editable install. We don't
> +    # really have a way to clean it up as it must exist past the shell lifetime
> +    # for tools like direnv to work properly. However, the total contents are
> +    # only a few kilobytes (independent of the size of the edited package) and
> +    # the operating system will clean it up e.g. on reboot.
> +    tmp_path=$(mktemp -d)
> +    export PATH="$tmp_path/bin:$PATH"
> +    export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"

`PYTHONPATH` is already set up by default in a shell with all the dependencies. Is adding one entry really a big problem?

I don't understand how the workflow of `buildEnv`/`withPackages` circumvents the issue or is a compatible workflow.
