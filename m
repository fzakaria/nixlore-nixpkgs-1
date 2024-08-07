From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2-strcase: init at 0.0.2
Date: Wed, 07 Aug 2024 15:33:06 +0000
Message-ID: <332802.rc1707277805@nixpkgs.nixlore.dev>
In-Reply-To: <332802.rc1706920343@nixpkgs.nixlore.dev>
References: <332802@nixpkgs.nixlore.dev> <332802.rc1706920343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332802#discussion_r1707277805
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-strcase/default.nix b/pkgs/development/python-modules/jinja2-strcase/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [
> +    freezegun
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "jinja2_strcase" ];
> +
> +  doCheck = false;

With `doCheck = true`, I get this output:
```
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
rootdir: /build/jinja2-strcase-0.0.2
collecting ... ^Mcollected 0 items

============================ no tests ran in 0.00s =============================
/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
```
 This didn't seem like a failure, so I disabled the tests to avoid spurious output. Was that a bad call?
