From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Mon, 28 Oct 2024 14:01:54 +0000
Message-ID: <351734.rc1819114648@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1818168496@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1818168496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1819114648
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meson-python/add-build-flags.sh b/pkgs/development/python-modules/meson-python/add-build-flags.sh
> @@ -3,7 +3,7 @@ mesonPythonBuildFlagsHook() {
>    for f in $mesonFlags; do
>      pypaBuildFlags+=" -Csetup-args=$f"
>      # This requires pip>23.0.1, see: https://meson-python.readthedocs.io/en/latest/how-to-guides/config-settings.html
> -    pipBuildFlags+=" --config-settings=setup-args=$f"
> +    appendToVar pipBuildFlags "--config-settings=setup-args=$f"

No, I mean in line 4 in this file there is still `pypaBuildFlags+= -Csetup-args=$f"`. But this should use `appendToVar`, too, right?

(Unfortunately GitHub won't let me make suggestions on unchanged lines, GitLab is much better...)
