From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Sat, 23 Nov 2024 21:19:50 +0000
Message-ID: <355377.c2495657683@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2495657683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue appears linked to any application that requires python e.g. ansible (as mentioned by @ironicbadger), borgmatic, kitty etc.

My build work fine when I remove any of those apps.

I have tried applying the overlay and the build no longer fails on ghostscript-10.04.0 but then fails on bulding some apps based on python e.g.

```
Building nix-darwin config...
nix --extra-experimental-features 'nix-command flakes'  build ".#darwinConfigurations.Virtuous-Dynamite.system" 
error: builder for '/nix/store/zbal30xk74avsmlgavbbw06zvklxs8sd-borgbackup-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/xklks5naxqwf3vbnnf4slppymnwl1shi-borgbackup-1.4.0/lib/python3.11/site-packages/borg/testsuite/xattr.py:64:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > /nix/store/xklks5naxqwf3vbnnf4slppymnwl1shi-borgbackup-1.4.0/lib/python3.11/site-packages/borg/testsuite/xattr.py:28: in assert_equal_se
       >     self.assert_equal(is_x, want_x)
       > E   AssertionError: Items in the first set but not the second:
       > E   b'com.apple.provenance'
       > =========================== short test summary info ============================
       > FAILED xattr.py::XattrTestCase::test - AssertionError: Items in the first set but not the second:
       > FAILED xattr.py::XattrTestCase::test_listxattr_buffer_growth - AssertionError: Items in the first set but not the second:
       > ============ 2 failed, 1290 passed, 278 skipped in 91.88s (0:01:31) ============
       For full logs, run 'nix log /nix/store/zbal30xk74avsmlgavbbw06zvklxs8sd-borgbackup-1.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/9p5gfwki4035v6g3grj8ry08rsljj7gr-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ahcs5rkj4n30cg4p3rk7y1yfqlr9gnb6-darwin-system-24.05.20241116.e8c38b7+darwin4.698a62c.drv' failed to build
error: Recipe `build` failed on line 11 with exit code 1
```

I excluded borgbackup and tried again, ansible installed ok but it took a while. It appeared to build the package from source.
