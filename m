From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Fri, 02 Aug 2024 18:12:59 +0000
Message-ID: <313995.rc1702172180@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1701916667@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1701916667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1702172180
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libpulseaudio,
> +  numpy,
> +  setuptools,
> +  testers,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "SoundCard";

still, the the `pname` that is provided for `buildPythonPackage` should be lowercase.

only the `fetchPypi`'s `pname` should have any upper case letters.

You can keep `version` in the `let in` block if you  don't want to use `rec`, but I think `pname` should just stay inside `buildPythonPackage`, since it's not needed anywhere else.
