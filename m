From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Tue, 05 Nov 2024 02:48:47 +0000
Message-ID: <351734.rc1828655434@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1827017437@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1827017437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1828655434
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -30,9 +37,9 @@ pythonNamespacesHook() {
>              # event of a "meta-package" package, which will just install
>              # other packages, but not produce anything in site-packages
>              # besides meta information
> -            if [ -d "${constructedPath}/../" -a -z ${dontRemovePth-} ]; then
> +            if [[ -d "${constructedPath}/../" ]] && [[ -z "${dontRemovePth-}" ]]; then

> I just forgot to move to `[[ ... ]]` when linting `pythonImportsCheckHook`.

Applied.
