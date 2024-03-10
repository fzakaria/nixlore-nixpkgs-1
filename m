From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.django_4: 4.2.10 -> 4.2.11
Date: Sun, 10 Mar 2024 05:09:35 +0000
Message-ID: <293240.c1987092810@nixpkgs.nixlore.dev>
In-Reply-To: <293240@nixpkgs.nixlore.dev>
References: <293240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293240#issuecomment-1987092810
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't build: (PR fixes (removes patch) https://github.com/NixOS/nixpkgs/pull/294651)
https://logs.ofborg.org/?key=nixos/nixpkgs.293240&attempt_id=e09560a6-5517-4bd9-bb39-2adb3d66a0a1
```console
npacking source archive /nix/store/mh2lgf70p0fx39pq8bbr22kwir9jcd3d-Django-4.2.11.tar.gz
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/mh2lgf70p0fx39pq8bbr22kwir9jcd3d-Django-4.2.11.tar.gz
source root is Django-4.2.11
calling 'postUnpack' function hook '_ensureNewerSources'
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
setting SOURCE_DATE_EPOCH to timestamp 1709538247 of file Django-4.2.11/setup.cfg
Running phase: patchPhase
applying patch /nix/store/aqp308nm04nrizzpr5fx649wqd5fzjqj-django_4_set_zoneinfo_dir.patch
patching file django/conf/__init__.py
Hunk #1 succeeded at 254 (offset 27 lines).
applying patch /nix/store/2q50q9ldqshmdd4yjiwf9zfzzf57qf57-django_4_tests.patch
patching file tests/admin_scripts/tests.py
patching file tests/auth_tests/test_hashers.py
patching file tests/settings_tests/tests.py
applying patch /nix/store/37xlyriwr23xsw606ka37jb6xq0yp3ls-bc8471f0aac8f0c215b9471b594d159783bac19b.patch
patching file tests/test_utils/tests.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_utils/tests.py.rej
error: builder for '/nix/store/xaqnwscww1z1wawqs8kx9m4q0009r98a-python3.11-Django-4.2.11.drv' failed with exit code 1;
       last 10 log lines:
       > applying patch /nix/store/2q50q9ldqshmdd4yjiwf9zfzzf57qf57-django_4_tests.patch
       > patching file tests/admin_scripts/tests.py
       > patching file tests/auth_tests/test_hashers.py
       > patching file tests/settings_tests/tests.py
       > applying patch /nix/store/37xlyriwr23xsw606ka37jb6xq0yp3ls-bc8471f0aac8f0c215b9471b594d159783bac19b.patch
       > patching file tests/test_utils/tests.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file tests/test_utils/tests.py.rej
       For full logs, run 'nix log /nix/store/xaqnwscww1z1wawqs8kx9m4q0009r98a-python3.11-Django-4.2.11.drv'.
```
