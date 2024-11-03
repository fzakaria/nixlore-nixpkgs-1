From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 18:27:30 +0000
Message-ID: <351734.rc1827038861@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1821498528@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1821498528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827038861
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -1,20 +1,27 @@
> [...]
>  pythonNamespacesHook() {
>      echo "Executing pythonNamespacesHook"
>  
> -    for namespace in ${pythonNamespaces[@]}; do
> +    # Python namespaces names are Python identifiers, which must not contain spaces.
> +    # See https://docs.python.org/3/reference/lexical_analysis.html
> +    # shellcheck disable=SC2048
> +    for namespace in ${pythonNamespaces[*]-}; do

I squashed those changes into the `pythonNamespaceHook: lint with ShellCheck` commit.
