From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 16:34:01 +0000
Message-ID: <371541.rc1962013141@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1962013141
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
> @@ -39,17 +41,23 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    # Disable some tests when building with beancount2
> +    SNAPSHOT_IGNORE = lib.versions.major python3Packages.beancount.version == "2";
> +  };
> +
>    preCheck = ''
> -    export HOME=$TEMPDIR
> +    # Needed for tests
> +    HOME = "$(mktemp -d)";

That's not gonna work.
