From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Thu, 10 Oct 2024 16:29:33 +0000
Message-ID: <347622.rc1795765932@nixpkgs.nixlore.dev>
In-Reply-To: <347622.rc1794684822@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev> <347622.rc1794684822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#discussion_r1795765932
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -176,23 +190,49 @@ buildPythonPackage {
> [...]
> +    "--deselect=test/python/testapi/testembeddings.py"
> +    "--deselect=test/python/testapi/testpipelines.py"
> +    "--deselect=test/python/testapi/testworkflow.py"
> +    "--deselect=test/python/testdatabase/testclient.py"
> +    "--deselect=test/python/testdatabase/testduckdb.py"
> +    "--deselect=test/python/testdatabase/testencoder.py"
> +    "--deselect=test/python/testworkflow.py"
> +  ];

Sadly, no. The failures happen when initializing the classes holding the tests (no way to list those in disabledTests).  Also, `disabledTestPaths` didn't work. I put them here after two hours of trying with disabledTestPaths.
