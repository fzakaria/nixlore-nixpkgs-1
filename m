From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Tue, 18 Mar 2025 13:28:11 +0000
Message-ID: <390147.rc2001050521@nixpkgs.nixlore.dev>
In-Reply-To: <390147.rc2000348967@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev> <390147.rc2000348967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#discussion_r2001050521
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
> @@ -0,0 +1,26 @@
> [...]
> +  settingsFormat = formats.toml { };
> +  configuration = lib.evalModules {
> +    modules = [
> +      {
> +        freeformType = settingsFormat.type;
> +      }
> +      {
> +        _file = "<treefmt2.buildConfig args>";

Normally I'd agree, but in this case we don't want to specify `_file = ./build-config.nix`, because we are wrapping the _user-supplied_ modules. Kinda like [how `deferredModule` wraps definitions](https://github.com/NixOS/nixpkgs/blob/3ce721a80ad42a51423666fbe471fd2d8cbfde48/lib/types.nix#L907-L909) with `_file = "${def.file}, via option ${showOption loc}"`.

I don't think we have access to the _actual_ location here,[^1] so the default `_file` only indicates the function name, to which the user's modules were passed.

---

I've added `_file = ./build-config.nix` to the _other_ module, along with some clarifying comments and a typo fix (`treefmt2` -> `treefmt`).

[^1]: I tried playing with `builtins.unsafeGetAttrPos`, but it always returned `null`. I'm guessing `makeOverridable` turning `buildConfig` into a functor is messing with attr locations?
