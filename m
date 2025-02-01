From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.watchdog: 5.0.3 -> 6.0.0
Date: Sat, 01 Feb 2025 16:13:33 +0000
Message-ID: <370643.c2629011704@nixpkgs.nixlore.dev>
In-Reply-To: <370643@nixpkgs.nixlore.dev>
References: <370643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370643#issuecomment-2629011704
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build error likely after this update. it looks like `test_inotify_c.py` needs to be added to the 
`disabledTestPaths`? I'm not sure though.
```
error: builder for '/nix/store/ympm65fag91r3dh5zqgzfq4wllzlhaja-python3.12-watchdog-6.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       > test_auto_restart_subprocess_termination[True] passed 1 out of the required 1 times. Success!
       > test_auto_restart_subprocess_termination[False] passed 1 out of the required 1 times. Success!
       > test_delayed_get passed 1 out of the required 1 times. Success!
       > test_nondelayed_get passed 1 out of the required 1 times. Success!
       > test_create passed 1 out of the required 1 times. Success!
       > test_delete passed 1 out of the required 1 times. Success!
       > test_modify passed 1 out of the required 1 times. Success!
       > test_chmod passed 1 out of the required 1 times. Success!
       > test_move passed 1 out of the required 1 times. Success!
       > test_case_change passed 1 out of the required 1 times. Success!
       > test_move_to passed 1 out of the required 1 times. Success!
       > test_move_from passed 1 out of the required 1 times. Success!
       > test_separate_consecutive_moves passed 1 out of the required 1 times. Success!
       > test_delete_self passed 1 out of the required 1 times. Success!
       > test_passing_unicode_should_give_unicode passed 1 out of the required 1 times. Success!
       > test_recursive_on passed 1 out of the required 1 times. Success!
       > test_recursive_off passed 1 out of the required 1 times. Success!
       > test_renaming_top_level_directory passed 1 out of the required 1 times. Success!
       > test_file_lifecyle passed 1 out of the required 1 times. Success!
       >
       > ===End Flaky Test Report===
       > =========================== short test summary info ============================
       > FAILED tests/test_inotify_c.py::test_select_fd - OSError: [Errno 24] Too many open files: '/build/pytest-of-nixbld/pytest-0/test_select_fd0/new_file'
       > ====== 1 failed, 162 passed, 3 skipped, 3 deselected in 61.21s (0:01:01) =======
```
