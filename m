From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable test_circular_imports test
Date: Sat, 07 Sep 2024 15:36:19 +0000
Message-ID: <340324.rc1748437319@nixpkgs.nixlore.dev>
In-Reply-To: <340324.patch.322047d654e9@nixpkgs.nixlore.dev>
References: <340324@nixpkgs.nixlore.dev> <340324.patch.322047d654e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340324#discussion_r1748437319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -605,6 +596,7 @@ in python.pkgs.buildPythonApplication rec {
>      "tests/hassfest"
>      # we don't care about code quality
>      "tests/pylint"
> +    "tests/test_circular_imports.py"

```suggestion
    # don't depend on debugpy, qwikswitch and sentry here, makes them expensive to review
    "tests/test_circular_imports.py"
```

I think this is the actual reason?
