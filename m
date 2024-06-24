From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Mon, 24 Jun 2024 23:07:35 +0000
Message-ID: <322192.rc1651747344@nixpkgs.nixlore.dev>
In-Reply-To: <322192.rc1651487633@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev> <322192.rc1651487633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#discussion_r1651747344
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/listparser/default.nix b/pkgs/development/python-modules/listparser/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [

i'm asking the opposite question ([in this thread](https://github.com/NixOS/nixpkgs/pull/271597)). packaging is only scalable because the idioms you learn from your first package apply to your second package, and soon enough it only takes 10 minutes to write a package even if your first package took a day.

that only works because we share idioms across much of nixpkgs. language-specific derivation wrappers already work against that and newer languages to nix ([zig](https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1627467997), [hare](https://github.com/NixOS/nixpkgs/pull/295155)) are trending toward stock `stdenv.mkDerivation` with a minimal amount of language-specific logic delegated to the derivation author in light of that (as little as asking them to add `nativeBuildInputs = [ zig.hook ]` to their package).

the changes i'm learning of here are contrary to all of that. it's not worth it for the 1000s of nixpkgs-maintainers-who-might-someday-want-to-package-a-python-library to learn _even more_ language-specific things whose specificity don't (yet?) seem to have much benefit to the packager.
