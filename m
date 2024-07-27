From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{blackdiag,seqdiag,actdiag,nwdiag}: drop nose dependency
Date: Sat, 27 Jul 2024 13:56:14 +0000
Message-ID: <330396.rc1693961997@nixpkgs.nixlore.dev>
In-Reply-To: <330396.rc1693960771@nixpkgs.nixlore.dev>
References: <330396@nixpkgs.nixlore.dev> <330396.rc1693960771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330396#discussion_r1693961997
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqdiag/fix_test_generate.patch b/pkgs/development/python-modules/seqdiag/fix_test_generate.patch
> @@ -0,0 +1,25 @@
> [...]
> +-    mainfunc = seqdiag.command.main
> +-    basepath = os.path.dirname(__file__)
> +-    files = get_diagram_files(basepath)
> +-    options = []
> +-
> +-    for testcase in testcase_generator(basepath, mainfunc, files, options):
> +-        yield testcase
> ++                                                   test_generate_with_separate)

`testcase_generator` was replaced with `test_generate_with_separate` with `blackdiag` migrate-to-pytest patch
Since it uses a pytest decoration (`@pytest.mark.parametrize`) it is collected automatically by pytest. All the logic is done through the single `import` statement
