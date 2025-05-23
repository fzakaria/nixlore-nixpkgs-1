From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 23 May 2025 15:17:54 +0000
Message-ID: <407434.rc2104815087@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.9d785861a7da@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.9d785861a7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2104815087
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +}:
> +{
> +  name ? "${args.pname}-${args.version}",
> +  src ? null,
> +  # The output hash of the dependencies for this project.
> +  denoDepsHash ? "",
> +  # The host platform, the output binary is compiled for.
> +  hostPlatform ? builtins.currentSystem,

This fails in pure-eval mode. Can we substitute it to `stdenv.hostPlatform.system`?
