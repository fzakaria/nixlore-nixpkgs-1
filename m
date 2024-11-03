From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 18:35:21 +0000
Message-ID: <351734.rc1827040256@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1827017376@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1827017376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827040256
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -1,20 +1,27 @@
> [...]
> +    for namespace in ${pythonNamespaces[*]-}; do
>          echo "Enforcing PEP420 namespace: ${namespace}"
> 
>          # split namespace into segments. "azure.mgmt" -> "azure mgmt"
> -        IFS='.' read -ra pathSegments <<<$namespace
> -        constructedPath=$out/@pythonSitePackages@
> +        # shellcheck disable=SC2206
> +        local -a pathSegments=(${namespace//./ })

Oops! I cannot recall why I made this change. The `read` one looks better. I'll change it back.
