From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Wed, 25 Jun 2025 14:41:56 +0000
Message-ID: <412971.rc2166907635@nixpkgs.nixlore.dev>
In-Reply-To: <412971.patch.c73953c7bea2@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev> <412971.patch.c73953c7bea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#discussion_r2166907635
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -304,21 +327,28 @@ rec {
> [...]
> +  pycharm-community-bin =
> +    lib.warnOnInstantiate
> +      "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This package will be replaced with jetbrains.pycharm-bin soon, once Jetbrains provides a way to build PyCharm from source. Until then updates may not be provided and plugins from nixpkgs may not work. You can use `jetbrains.pycharm-bin` in the meantime."
> +      (buildPycharm {
> +        pname = "pycharm-community";
> +      });
> +
> +  # TODO: Replace with alias (see bottom) once pycharm-src is available.

Is this TODO comment implying there is no way for a user to "resolve" the warning on their end? (At least, without switching to the `-bin` package)

If so, I would hold off on adding the warning until we can add an alias, then use the alias itself as the trigger for the warning.

Unless it is possible that `pycharm-src` will never be available, in which case I'd move the entire package into the `allowAliases` set, and consider it "deprecated".

Note: that `allowAliases` is used for deprecated, renamed, _and_ removed packages; not just actual aliases.
