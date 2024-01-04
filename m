From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Thu, 04 Jan 2024 11:33:33 +0000
Message-ID: <277394.rc1441641568@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437948522@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437948522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1441641568
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, commandlines
> +, unittestCheckHook
> +, pexpect
> +, naked
> +, nix-update-script
> +}:
> +
> +buildPythonPackage rec {

Thanks for writing the test. Great work.
However, after reading this code, I'm strongly convinced that this is not a library, at least at this point.
Python does not have private objects as a language specification, so you can access all functions and methods, even if they are not intended to be exposed.
In this example, you are just accessing an unstable internal function that has no API documentation, no signature, and no simple docstring.
If you really want to use it as a library in your own scripts, please use `toPythonModule`.
