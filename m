From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 15:54:25 +0000
Message-ID: <328422.rc1688313353@nixpkgs.nixlore.dev>
In-Reply-To: <328422.rc1688275312@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.rc1688275312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1688313353
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/package.nix b/pkgs/by-name/xe/xevd/package.nix
> @@ -18,12 +19,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = builtins.toString (
> +    builtins.map (w: "-Wno-error=" + w) [
> +      # Fixed upstream in 325fd9f94f3fdf0231fa931a31ebb72e63dc3498 but might
> +      # change behavior, therefore opted to leave it out for now.
> +      (lib.optionalString (! lib.versionOlder "0.5.0" finalAttrs.version)
> +        "for-loop-analysis"
> +      )

Good catch, pushed fixups so as not to mess with review comments, I can squash when reviews are done.
