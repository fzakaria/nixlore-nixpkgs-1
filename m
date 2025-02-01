From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.octave-kernel: init at 0.36.0
Date: Sat, 01 Feb 2025 22:12:56 +0000
Message-ID: <364327.rc1938355178@nixpkgs.nixlore.dev>
In-Reply-To: <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev> <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327#discussion_r1938355178
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octave-kernel/default.nix b/pkgs/development/python-modules/octave-kernel/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ipykernel
> +  ];
> +
> +  optional-dependencies = {
> +    test = [
> +      pytest
> +      nbconvert
> +    ];

Please add `nativeCheckInputs = [ pytestCheckHook nbconvert ];` to ensure the tests are run.

And maybe remove `optional-dependencies.test`. Unless there is a reason to keep it.
