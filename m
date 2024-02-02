From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Fri, 02 Feb 2024 09:56:20 +0000
Message-ID: <282148.rc1475822003@nixpkgs.nixlore.dev>
In-Reply-To: <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev> <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#discussion_r1475822003
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,89 +1,86 @@
> [...]
> -      renderer/renderer.gyp:mozc_renderer
> +  bazelTargets = [ "package" ];
>  
> -    runHook postBuild
> +  postPatch = ''
> +    substituteInPlace src/config.bzl \
> +      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open" \
> +      --replace-fail "/usr" "$out"

:+1: for `--replace-fail`
