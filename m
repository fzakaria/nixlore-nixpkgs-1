From: "hendrikheil" <hendrikheil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.46b0
Date: Mon, 05 Aug 2024 07:51:45 +0000
Message-ID: <331707.rc1703689593@nixpkgs.nixlore.dev>
In-Reply-To: <331707.rc1703098880@nixpkgs.nixlore.dev>
References: <331707@nixpkgs.nixlore.dev> <331707.rc1703098880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331707#discussion_r1703689593
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlalchemy";
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    sqlalchemy_1_4

I don't think we're able to add this package then, the tests package fail with sqlalchemy ^2.0 currently.
