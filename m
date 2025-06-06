From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 17:04:16 +0000
Message-ID: <413747.rc2132558046@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.4ad7d58513de@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.4ad7d58513de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132558046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conjure-python-client/default.nix b/pkgs/development/python-modules/conjure-python-client/default.nix
> @@ -1,24 +1,46 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pyyaml
> +  ];
> +
> +  # some tests depend on a code generator that isn't available in nixpkgs
> +  # https://github.com/palantir/conjure-python-client/blob/3.0.0/CONTRIBUTING.md?plain=1#L23
> +  pytestFlagsArray = [

Use `disabledTestPaths`.
