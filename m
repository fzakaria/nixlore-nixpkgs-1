From: "Siegema" <Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Sat, 19 Jul 2025 03:32:47 +0000
Message-ID: <398562.rc2217126306@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2042990458@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2042990458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2217126306
X-GitHub-Login: Siegema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    h2
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "supafunc" ];
> +
> +  # tests are not in pypi package

I was mistaken at that time for some of these. The pytesthook with other tools in buildinputs works for 

supabase: I can run the tests

realtime: I can run partial tests, when including pytest-asyncio the tests runs/hangs forever

storage3: Can't run the tests due to their mock db not starting

supafunc: they did a name change and supabase requires the old name still, from what I can tell before pushing to pypi they rename the package from supabase_functions to supafunc. so I didn't change that and the test aren't found in the pypi package so I only check the import.

gotrue: same as supafunc
