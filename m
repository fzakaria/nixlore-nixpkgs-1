From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optuna-dashboard: init at 0.18.0
Date: Tue, 17 Jun 2025 09:59:42 +0000
Message-ID: <417487.rc2151859700@nixpkgs.nixlore.dev>
In-Reply-To: <417487.patch.830188f8b5bc@nixpkgs.nixlore.dev>
References: <417487@nixpkgs.nixlore.dev> <417487.patch.830188f8b5bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417487#discussion_r2151859700
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pythonImportsCheck = [ "optuna_dashboard" ];
> +
> +  meta = with lib; {
> +    description = "Real-time Web Dashboard for Optuna.";
> +    homepage = "https://pypi.org/project/optuna-dashboard/";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ jherland ];
> +  };

```suggestion
  meta = {
    description = "Real-time Web Dashboard for Optuna.";
    homepage = "https://pypi.org/project/optuna-dashboard/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jherland ];
    mainProgram = "optuna-dashboard";
  };
```
1. Try not to use `with lib`, it's a large scope and such operations slow down eval (`lib.maintainers` is smaller, so it's fine to `with` it).
2. This module has only one executable, better set it as mainProgram
