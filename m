From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 23 May 2025 16:59:24 +0000
Message-ID: <407434.rc2105045411@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.2335220e54fa@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.2335220e54fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2105045411
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/build-deno-package/hooks/default.nix b/pkgs/build-support/deno/build-deno-package/hooks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  denoTaskPrefix,
> +  binaryEntrypointPath,
> +}:
> +{
> +  denoConfigHook = makeSetupHook {
> +    name = "deno-config-hook";
> +    substitutions = {
> +      denortBinary = lib.optionalString (binaryEntrypointPath != null) "${denort}/bin/denort";

`"${denort}/bin/denort" -> lib.getExe denort`.
