From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {wrapGAppsHook, patchShebangs}: fix issues with set -u
Date: Sat, 21 Dec 2024 20:10:07 +0000
Message-ID: <366553.rc1894681034@nixpkgs.nixlore.dev>
In-Reply-To: <366553.rc1894601677@nixpkgs.nixlore.dev>
References: <366553@nixpkgs.nixlore.dev> <366553.rc1894601677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366553#discussion_r1894681034
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -28,7 +28,7 @@ gappsWrapperArgsHook() {
>      fi
>  
>      for v in ${wrapPrefixVariables:-} GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
> -        if [ -n "${!v}" ]; then
> +        if [ -n "${!v:-}" ]; then

I'd rather avoid any possible regressions with this. I don't know what it does, how it's used nor anything.
I'd rather just keep the functionality the same to make the change as simple as possible.
