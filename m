From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.3.0 -> 1.3.1
Date: Sun, 21 Jan 2024 23:19:39 +0000
Message-ID: <277403.c1902800051@nixpkgs.nixlore.dev>
In-Reply-To: <277403@nixpkgs.nixlore.dev>
References: <277403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277403#issuecomment-1902800051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect` this broke `python311Packages.pygit2` on [staging-next](https://github.com/NixOS/nixpkgs/pull/281828):
```
___________________________ test_lookup_branch_local ___________________________

testrepo = pygit2.Repository('/build/pytest-of-nixbld/pytest-0/test_lookup_branch_local0/testrepo/.git/')

    def test_lookup_branch_local(testrepo):
        branch = testrepo.lookup_branch('master')
        assert branch.target.hex == LAST_COMMIT
        branch = testrepo.lookup_branch(b'master')
        assert branch.target.hex == LAST_COMMIT

        branch = testrepo.lookup_branch('i18n', pygit2.GIT_BRANCH_LOCAL)
        assert branch.target.hex == I18N_LAST_COMMIT
        branch = testrepo.lookup_branch(b'i18n', pygit2.GIT_BRANCH_LOCAL)
        assert branch.target.hex == I18N_LAST_COMMIT

        assert testrepo.lookup_branch('not-exists') is None
        assert testrepo.lookup_branch(b'not-exists') is None
        if os.name == 'posix':  # this call fails with an InvalidSpecError on NT
>           assert testrepo.lookup_branch(b'\xb1') is None
E           UnicodeDecodeError: 'utf-8' codec can't decode byte 0xb1 in position 28: invalid start byte

test/test_branch.py:154: UnicodeDecodeError
```
