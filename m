From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 16:52:07 +0000
Message-ID: <347194.rc1818140195@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818075013@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818075013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818140195
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -1,20 +1,26 @@
> [...]
> +
>  echo "Sourcing python-namespaces-hook"
>  
>  pythonNamespacesHook() {
>      echo "Executing pythonNamespacesHook"
>  
> -    for namespace in ${pythonNamespaces[@]}; do
> +    # Assume the elemnts of pythonNamespaces do not contain spaces

I think here it is:

https://docs.python.org/3/reference/lexical_analysis.html#identifiers

Python identifiers must not contain space characters, and Python namespace names are identifiers, so Python namespace names must not contain space characters.
