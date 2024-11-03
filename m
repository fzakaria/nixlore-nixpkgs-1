From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 19:08:06 +0000
Message-ID: <351734.rc1827046812@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1827017007@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1827017007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827046812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -1,18 +1,24 @@
> [...]
> +    if [ -n "${pythonImportsCheck[*]-}" ]; then
> +        echo "Check whether the following modules can be imported: ${pythonImportsCheck[*]}"
> +        # shellcheck disable=SC2154
> +        pythonImportsCheckOutput="$out"
> +        if [ -n "${python-}" ]; then
>              echo "Using python specific output \$python for imports check"
> -            pythonImportsCheckOutput=$python
> +            pythonImportsCheckOutput="$python"

Hmm... maybe shellcheck doesn't even enforce this? Seems to be a "let's fix this before shellcheck complains" thing. I just tried and I don't get an error for `foo=$bar`.
