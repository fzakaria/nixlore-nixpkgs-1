From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.54.1 -> 0.54.2
Date: Sat, 27 Jul 2024 19:40:26 +0000
Message-ID: <330472.c2254236726@nixpkgs.nixlore.dev>
In-Reply-To: <330472@nixpkgs.nixlore.dev>
References: <330472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330472#issuecomment-2254236726
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for chiming in on this, @dwt, much appreciated.

All of the packages that failed to build also fail to build on a recent commit on master (0ad7ed487c49eaee43c557133c6e37612d59a632) leading me to believe that these failures are unrelated to the changes proposed in this PR.

Anyone know if these issues are already reported or being worked on?

FWIW: The pythonPackages fail with the following error:
```
       > _________________________ IterFzfTest.test_select_one __________________________
       >
       > self = <iterfzf.test_iterfzf.IterFzfTest testMethod=test_select_one>
       >
       >     def test_select_one(self):
       >         choice = iterfzf.iterfzf(
       >             flavors, query="Vani", __extra__=["-1"], executable="/nix/store/1pjgd1qxjr03wazna10r75svr4mixa2k-fzf-0.54.1/bin/fzf"
       >         )
       > >       self.assertEqual("Vanilla", choice)
       > E       AssertionError: 'Vanilla' != None
       >
       > iterfzf/test_iterfzf.py:20: AssertionError
```
