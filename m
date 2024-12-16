From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Mon, 16 Dec 2024 19:21:14 +0000
Message-ID: <328890.rc1887373678@nixpkgs.nixlore.dev>
In-Reply-To: <328890.rc1885915105@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.rc1885915105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1887373678
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
> @@ -0,0 +1,60 @@
> [...]
> +espanso.overrideAttrs (previousAttrs: {
> +  inherit pname;
> +
> +  buildInputs = previousAttrs.buildInputs ++ [ wrapperLib ];
> +
> +  nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
> +    autoPatchelfHook
> +    patchelfUnstable

I think we do. The wrapper library works by renaming the `readlink` symbol into `readlink_wrapper`. This is done via the `--rename-dynamic-symbols` flag of patchelf, which was added in [release 0.18.0](https://github.com/NixOS/patchelf/releases/tag/0.18.0) (third bullet point in changelog). Stable NixOS currently has patchelf 0.15. (There is a brief explanation why patchelfUnstable is required at the top of `espanso-capdacoverride.nix`.)
