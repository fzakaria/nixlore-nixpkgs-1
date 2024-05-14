From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 14:05:17 +0000
Message-ID: <311156.rc1600106436@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.68fee0ea337e@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.68fee0ea337e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600106436
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
> @@ -37,16 +37,16 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  nativeCheckInputs = [ mock nose pytest ];
> +  nativeCheckInputs = [ mock pynose pytest ];
>    # most tests talk to a service
>    checkPhase = ''
>      HOME=$TMPDIR pytest chart_studio/tests/test_core chart_studio/tests/test_plot_ly/test_api
>    '';

```suggestion
  nativeCheckInputs = [ mock pytestCheckHook ];
  
  preCheck = ''
    export HOME=$TMPDIR
  '';

  # most tests talk to a service
  pytestFlagsArray = [
    "chart_studio/tests/test_core"
    "chart_studio/tests/test_plot_ly/test_api"
  ];
```
They don't have `nose` anymore.
https://github.com/plotly/plotly.py/pull/2217
