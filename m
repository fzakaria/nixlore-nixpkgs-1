From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2024 06:50:14 +0000
Message-ID: <358086.rc1855378915@nixpkgs.nixlore.dev>
In-Reply-To: <358086.patch.138a57266b8d@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev> <358086.patch.138a57266b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#discussion_r1855378915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -122,6 +122,14 @@ python3Packages.buildPythonApplication {
> [...]
>  
> +  pytestFlagsArray = [
> +    # beets.ui.UserError: unknown command 'autobpm'
> +    "--deselect" "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
> +
> +    # AssertionError: assert 0 == 117
> +    "--deselect" "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
> +  ];

This doesn't work with the `disabledTests` array variable?
