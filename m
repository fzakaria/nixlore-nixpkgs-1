From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.50b0
Date: Sat, 15 Feb 2025 12:51:06 +0000
Message-ID: <379424.rc1957112638@nixpkgs.nixlore.dev>
In-Reply-To: <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
References: <379424@nixpkgs.nixlore.dev> <379424.patch.02e56bc14ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379424#discussion_r1957112638
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildPythonPackage rec {
> +  inherit (opentelemetry-instrumentation) version src;
> +  pname = "opentelemetry-instrumentation-sqlalchemy";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/${pname}";

```suggestion
  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlalchemy";
```
