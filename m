From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 23:11:50 +0000
Message-ID: <287364.rc1503426438@nixpkgs.nixlore.dev>
In-Reply-To: <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503426438
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
> @@ -1,14 +1,54 @@
> [...]
> +  inherit name;
>    builder = ./substitute.sh;
>    inherit (args) src;
>    preferLocalBuild = true;
>    allowSubstitutes = false;
> -} // args // { replacements = args.replacements; })
> +} // args // lib.optionalAttrs (args ? substitutions) {
> +  substitutions = lib.escapeShellArgs args.substitutions;

Because this uses `lib.escapeShellArgs`, does this imply that it will reject raw strings, unlike the previous `replacements` semantics?
