From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Fri, 29 Nov 2024 13:26:21 +0000
Message-ID: <353086.rc1863525551@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832647846@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832647846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1863525551
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    mainProgram = "sqlcipher3";
> +    homepage = "https://github.com/coleifer/sqlcipher3";
> +    description = "Python 3 bindings for SQLCipher";
> +    platforms = platforms.unix;

Hello!

I just (force-)pushed to your branch.

Just added pythonImportChecks hook. That one checks that the exported module, sqliteciphers3 in this case, can be imported - which gives some indication that the build is not completely broken.

The problem with pytestCheckHook here is that the test files don't start with "test_". We would need to patch in a pytest.ini or so with "python_files" set, but then we run into a nixpkgs problem where the built python extension is only installed in the output, not in the build directory where the checkPhase runs by default.

We could fix that, but I'd prefer to do that in another PR if needed. You are also correct that we would have to download the source from github or so for that to work.
