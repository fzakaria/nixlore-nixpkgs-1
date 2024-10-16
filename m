From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.androguard: clean up dependencies; modernize
Date: Wed, 16 Oct 2024 16:44:41 +0000
Message-ID: <348932.c2417376681@nixpkgs.nixlore.dev>
In-Reply-To: <348932@nixpkgs.nixlore.dev>
References: <348932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348932#issuecomment-2417376681
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmmm, diffoscope buit for me 🤔 not sure why it failed for you, do you have a build log @NickCao ?
```
__________________________________ test_stat ___________________________________

differences = [<Difference /build/pytest-of-nixbld/pytest-0/test_stat0/a/dir -- /build/pytest-of-nixbld/pytest-0/test_stat0/b/dir [<...t-of-nixbld/pytest-0/test_stat0/b/dir/text [<Difference stat {} -- stat {} []>]>, <Difference stat {} -- stat {} []>]>]

    def test_stat(differences):
>       assert "stat" in differences[0].details[0].details[0].source1
E       IndexError: list index out of range

tests/comparators/test_directory.py:75: IndexError
```
I suppose it's 64bit inode number hitting again....
