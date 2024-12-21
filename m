From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {wrapGAppsHook, patchShebangs}: fix issues with set -u
Date: Sat, 21 Dec 2024 10:51:42 +0000
Message-ID: <366553.rc1894601677@nixpkgs.nixlore.dev>
In-Reply-To: <366553.patch.5999408249a8@nixpkgs.nixlore.dev>
References: <366553@nixpkgs.nixlore.dev> <366553.patch.5999408249a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366553#discussion_r1894601677
X-GitHub-Login: wolfgangwalther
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

How about checking whether the variable is set explicitly?

```suggestion
        if [ -v "$v" ]; then
```

Note this is a small change of behavior: Previously, setting one of the variables to an empty string would result in **not** adding a --prefix for them, while after this change it would result in a --prefix with an empty value. I wouldn't expect that to cause problems, though - and it's more explicit.
