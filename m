From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{cirq,cirq-core,cirq-google,cirq-rigetti,quil,pyquil}: cleanup & fix
Date: Sun, 23 Feb 2025 02:45:31 +0000
Message-ID: <384232.rc1966653861@nixpkgs.nixlore.dev>
In-Reply-To: <384232.patch.126a79f8185f@nixpkgs.nixlore.dev>
References: <384232@nixpkgs.nixlore.dev> <384232.patch.126a79f8185f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384232#discussion_r1966653861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
> @@ -53,13 +50,8 @@ buildPythonPackage rec {
> [...]
> -  disabledTests = [
> -    # Syrupy snapshot needs to be regenerated
> -    "test_filter_instructions"
> -  ];
> -
>    meta = {
> -    changelog = "https://github.com/rigetti/quil-rs/blob/${src.rev}/quil-py/CHANGELOG.md";
> +    changelog = "https://github.com/rigetti/quil-rs/blob/quil-py/v${version}/quil-py/CHANGELOG.md";

As this package's maintainer, I object.
Also, @r-ryantm will change it to `${src.tag}`.
