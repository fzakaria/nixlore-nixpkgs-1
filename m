From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Wed, 03 Jan 2024 19:02:12 +0000
Message-ID: <278003.rc1440821382@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1439079637@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1439079637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1440821382
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/${python.sitePackages}/tests
> +  '';
> +

> Try deleting the pysqlite3 directory from CWD which might shadow the import

@SuperSandro2000 tried with no luck. If I delete it, the test is not run.
