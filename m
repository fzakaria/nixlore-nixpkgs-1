From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove top level `with` in `pkgs/build-support/cc-wrapper/default.nix`
Date: Tue, 12 Mar 2024 07:23:29 +0000
Message-ID: <295213.rc1520967350@nixpkgs.nixlore.dev>
In-Reply-To: <295213.patch.6c9f0a870b2e@nixpkgs.nixlore.dev>
References: <295213@nixpkgs.nixlore.dev> <295213.patch.6c9f0a870b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295213#discussion_r1520967350
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -407,9 +424,9 @@ stdenv.mkDerivation {
> [...]
>    setupHooks = [
>      ../setup-hooks/role.bash
> -  ] ++ lib.optional (cc.langC or true) ./setup-hook.sh
> -    ++ lib.optional (cc.langFortran or false) ./fortran-hook.sh
> -    ++ lib.optional (targetPlatform.isWindows) (stdenv.mkDerivation {
> +  ] ++ optional (cc.langC or true) ./setup-hook.sh
> +    ++ optional (cc.langFortran or false) ./fortran-hook.sh
> +    ++ optional (targetPlatform.isWindows) (stdenv.mkDerivation {

As a side quest, it would be nice to clarify the usage of `optional` versus `optionals`. Here's a very good example.

My perspective leans towards favouring `optionals` for a couple of reasons. Given that `setupHooks` is inherently a list, using `optional` can misleadingly suggest that adding a single item, such as `./setup-hook.sh`, directly to it is possible in Nix (_spoiler: it's not, only a list can be added to another list_).

In contrast, `optional` implicitly wraps elements into a list, which could inadvertently complicate the learning process for new users of the ecosystem. Opting for `optionals` might alleviate some of this confusion by better indicating that multiple items can be conditionally added.
