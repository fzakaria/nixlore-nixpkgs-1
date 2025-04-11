From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Fri, 11 Apr 2025 22:59:17 +0000
Message-ID: <397636.rc2040390083@nixpkgs.nixlore.dev>
In-Reply-To: <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040390083
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "colcon_notification"
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--ignore=test/test_flake8.py"
> +    "--ignore=test/test_spell_check.py"

```suggestion
  disabledTestPaths = [
    # Linting/formatting tests are not relevant and would require extra dependencies
    "test/test_flake8.py"
    "test_spell_check.py"
```
