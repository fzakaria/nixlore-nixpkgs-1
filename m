From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepgram-sdk: init at 3.1.7
Date: Thu, 21 Mar 2024 18:04:46 +0000
Message-ID: <293287.rc1534399707@nixpkgs.nixlore.dev>
In-Reply-To: <293287.rc1512556965@nixpkgs.nixlore.dev>
References: <293287@nixpkgs.nixlore.dev> <293287.rc1512556965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293287#discussion_r1534399707
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepgram-sdk/default.nix b/pkgs/development/python-modules/deepgram-sdk/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "deepgram-sdk";
> +  version = "3.1.7";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  doCheck = false;

With doCheck the test step was failing with `pop_var_context: head of shell_variables not a function context`:

```
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.13, pytest-8.0.2, pluggy-1.4.0
rootdir: /build/deepgram-sdk-3.1.7
plugins: anyio-4.3.0
collecting ... ^Mcollected 0 items                                                              

============================ no tests ran in 0.02s =============================
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```
