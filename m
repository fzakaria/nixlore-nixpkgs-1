From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Tue, 02 Jan 2024 12:21:47 +0000
Message-ID: <278003.rc1439401059@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1439079637@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1439079637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439401059
X-GitHub-Login: KAction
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

Does it build for you? Because for me it collects 0 tests and fails.

After more careful looking, it seems that upstream uses `unittest`, so you need `unittestCheckHook`.
It complains about `No module named 'pysqlite3._sqlite3'`, so you will need to figure out how to fix that.
