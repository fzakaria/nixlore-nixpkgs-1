From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable test_circular_imports test
Date: Sat, 07 Sep 2024 16:02:34 +0000
Message-ID: <340324.rc1748534659@nixpkgs.nixlore.dev>
In-Reply-To: <340324.rc1748437319@nixpkgs.nixlore.dev>
References: <340324@nixpkgs.nixlore.dev> <340324.rc1748437319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340324#discussion_r1748534659
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -605,6 +596,7 @@ in python.pkgs.buildPythonApplication rec {
>      "tests/hassfest"
>      # we don't care about code quality
>      "tests/pylint"
> +    "tests/test_circular_imports.py"

Oh yep, that's the main reason for removing it, but the test is also redundant. It just verifies the imports of a few components, which should be covered by their respective component tests. I'll clarify it!

Also `qwikswitch` isn't needed for the test, I just noticed that it isn't necessary (anymore?). It looks like it may have been added because of:

https://github.com/home-assistant/core/blob/444560543ccf793ae423e31b63875bef79923d59/tests/test_config.py#L1280
