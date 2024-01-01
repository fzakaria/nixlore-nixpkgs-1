From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 04:58:06 +0000
Message-ID: <278003.rc1438961697@nixpkgs.nixlore.dev>
In-Reply-To: <278003.patch.0af8eaad4448@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.patch.0af8eaad4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1438961697
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/${python.sitePackages}/tests
> +  '';
> +
> +  pythonImportsCheck = [ "pysqlite3" ];

`nativeCheckInputs = [ pytestCheckHook];`?
