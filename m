From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-sqlalchemy: init at 0.46b0
Date: Sun, 04 Aug 2024 07:27:35 +0000
Message-ID: <331707.rc1703098880@nixpkgs.nixlore.dev>
In-Reply-To: <331707.patch.a4d02aded21f@nixpkgs.nixlore.dev>
References: <331707@nixpkgs.nixlore.dev> <331707.patch.a4d02aded21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331707#discussion_r1703098880
X-GitHub-Login: natsukium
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

Please don't propagate such a versioned package.
It causes a package conflict due to `PYTHONPATH`.

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
