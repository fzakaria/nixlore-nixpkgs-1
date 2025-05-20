From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Tue, 20 May 2025 09:51:03 +0000
Message-ID: <407423.rc2097533388@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2097533388
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    typing-extensions
> +    xeddsa
> +  ];
> +
> +  # The inter-dependence between omemo and oldmemo causes a circular dependency issue

In that case add `omemo.overridePythonAttrs { doCheck = true; }` to `passthru.tests`.
