From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: cleanup
Date: Fri, 10 Jan 2025 07:49:56 +0000
Message-ID: <372512.rc1909953880@nixpkgs.nixlore.dev>
In-Reply-To: <372512.rc1909945953@nixpkgs.nixlore.dev>
References: <372512@nixpkgs.nixlore.dev> <372512.rc1909945953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372512#discussion_r1909953880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -72,7 +79,9 @@ python3Packages.buildPythonApplication rec {
>      ''
>        export HOME=$(mktemp -d)
>        export FONTCONFIG_FILE=${fontsConf};
> -      # For tests/test_misc.py::test_autostart
> +    ''
> +    # For tests/test_misc.py::test_autostart

I was taking this opportunity to remove comments from nix strings. This helps preventing useless rebuilds when rewording/changing those comments.

If you prefer to keep it like this, I can revert this change.
