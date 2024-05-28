From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Tue, 28 May 2024 00:23:56 +0000
Message-ID: <313358.rc1616447850@nixpkgs.nixlore.dev>
In-Reply-To: <313358.rc1613296469@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.rc1613296469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1616447850
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -4,6 +4,7 @@
>  , bash-completion
>  , pkg-config
>  , perl
> +, withPython ? true, python3

This is a small hint from an [old book](https://www.amazon.com/Practice-Programming-Addison-Wesley-Professional-Computing/dp/020161586X) about naming ~~variables~~ attributes:
Boolean variables should have Boolean-ish names.

In Scheme this is easy: just add a question mark at the end.
But this is not Guix, so we need another convention.

The purpose of this attribute is to control if the Python module will be built. Then a good name would be `buildPythonModule`, or maybe `buildPythonBindings` (to not clash with the already used function name `buildPythonModule`). 

Think on this like asking a question, "do you want to build the Python bindings?" Yes = true, No = false.

On the other hand, the other two are a bit ambiguous:

- `withPython` looks like it will bring all Python ecosystem bundled
- `pythonBindings` looks like a list of Python bindings provided after the build.
