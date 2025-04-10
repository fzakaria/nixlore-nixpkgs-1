From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Thu, 10 Apr 2025 19:35:28 +0000
Message-ID: <397787.rc2038173959@nixpkgs.nixlore.dev>
In-Reply-To: <397787.patch.70c8537a040d@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev> <397787.patch.70c8537a040d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#discussion_r2038173959
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -93,27 +76,26 @@ buildPythonPackage rec {
> [...]
>    ];
> +
>    disabledTestPaths =
>      [
> -      # unable to locate orca binary, adding the package does not fix it
> -      "plotly/tests/test_orca/"
> +      # needs anywidget, but adding that requires building JS files
> +      "tests/test_io/test_to_from_json.py"

Not sure about this one, feels bad to completely ignore it, but I wasn't able to get it to work
