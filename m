From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.3.8 -> 2.3.9
Date: Thu, 30 Nov 2023 19:27:30 +0000
Message-ID: <269547.rc1411168723@nixpkgs.nixlore.dev>
In-Reply-To: <269547.rc1410798488@nixpkgs.nixlore.dev>
References: <269547@nixpkgs.nixlore.dev> <269547.rc1410798488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269547#discussion_r1411168723
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -8,18 +8,30 @@
> [...]
> +      export CIBUILDWHEEL=1
> +      export FROZENDICT_PURE_PY=0
> +    else
> +      export CIBUILDWHEEL=0
> +      export FROZENDICT_PURE_PY=1
> +    fi
> +  '';
> +

Very neat. I appreciate the effort, but possibly-flaky update scripts are IMO scarier than unnecessarily being downgraded to the pure-python implementation. Many packages stops receiving love when r-ryantm stops making PRs
