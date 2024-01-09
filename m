From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: init at 1.1.0
Date: Tue, 09 Jan 2024 17:51:21 +0000
Message-ID: <275531.rc1446421710@nixpkgs.nixlore.dev>
In-Reply-To: <275531.rc1446408374@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev> <275531.rc1446408374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531#discussion_r1446421710
X-GitHub-Login: thiagokokada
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

My bad, it seems my knowledge of Python packaging in nixpkgs is really lacking for now. I thought it was fine to merge this as-is because this was a `buildPythonApplication`, but it seems not. Will avoid merging those for now, at least until my knowledge of Python packages get up-to the task again.

Since both you @mweinelt  and @Janik-Haag (via Matrix) seems to be against how the state of this package is currently, should we revert this PR and get a new one? Especially because of the breakage of `python3Packages.bloodhound-py`?
