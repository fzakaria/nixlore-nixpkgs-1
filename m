From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Tue, 02 Jan 2024 17:53:54 +0000
Message-ID: <278003.rc1439682296@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1439079637@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1439079637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439682296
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

@KAction I implemented `unittestCheckHook` and I tried to use this:
```nix
  postPatch = ''
    substituteInPlace pysqlite3/dbapi2.py \
      --replace pysqlite3._sqlite3 _sqlite3
  '';
```
As output I get:
```
Ran 0 tests in 0.000s

OK
Finished executing unittestCheckPhase
/nix/store/0cjafmr1wmnqk6qw43s9vfbrqpdp8m0a-python3.11-pysqlite3-0.5.2
```
but I don't get error. Despite I get 0 tests, is it good?
