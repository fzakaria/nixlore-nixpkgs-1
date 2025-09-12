From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.doubles: init at 1.5.3
Date: Fri, 12 Sep 2025 17:51:50 +0000
Message-ID: <357592.rc2345042009@nixpkgs.nixlore.dev>
In-Reply-To: <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev> <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592#discussion_r2345042009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    (pytestCheckHook.override { pytest = pytest_7; })
> +  ];
> +
> +  # To avoid a ValueError: Plugin already registered under a different name:
> +  # doubles.pytest_plugin
> +  preCheck = ''
> +    export pytestFlags="-p no:doubles"
> +  '';

```suggestion
  # To avoid a ValueError: Plugin already registered under a different name:
  # doubles.pytest_plugin
  pytestFlags = [
    "-p"
    "no:doubles"
  ];
```
