From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.modularcalculator: init at 1.5.0
Date: Mon, 02 Jun 2025 11:55:07 +0000
Message-ID: <412879.rc2120927395@nixpkgs.nixlore.dev>
In-Reply-To: <412879.rc2119245233@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev> <412879.rc2119245233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879#discussion_r2120927395
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pyyaml
> +    scipy
> +  ];
> +
> +  dependencies = [ strct ];
> +

I didn't manage to get `unittestCheckHook` working, I'm not sure if it is possible with the upstream tests layout.
I added a `checkPhase` that runs `tests.py` in e0dd82d939fb7babf4ec1aae60e04cc9f28f6ca6. If everything looks good to you now I can squash the commits.

**Edit:** Also updated the package to the last version in the process.
**Edit2:** I also patched `testrunner.py` in b231dda38decbf19a78ff007171d015fa1d0ff49 to make it crash if some test fails.
