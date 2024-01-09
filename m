From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: init at 1.1.0
Date: Tue, 09 Jan 2024 17:37:41 +0000
Message-ID: <275531.rc1446408374@nixpkgs.nixlore.dev>
In-Reply-To: <275531.patch.07520a61c593@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev> <275531.patch.07520a61c593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531#discussion_r1446408374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +      hash = "sha256-mDVKvY7+c9WhDyEJnYC774Xs7ffKIqQW/yAlClGs2RY=";
> +    };
> +    propagatedBuildInputs = with python.pkgs; [
> +      python-easyconfig
> +      jsonform
> +      jsonsir
> +    ];
> +  };

Packaging python dependencies like this doesn't fly.

They all need to go into `python-modules` and have their own package definition, use `pyproject = true;`, enable tests, enable import checks, the whole thing. This is absolutely falling short of expectations and shouldn't have been merged.
