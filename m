From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: prevent runtime references via __FILE__ but in a reversible manner
Date: Wed, 31 Jan 2024 11:05:52 +0000
Message-ID: <279455.c1918885734@nixpkgs.nixlore.dev>
In-Reply-To: <279455@nixpkgs.nixlore.dev>
References: <279455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279455#issuecomment-1918885734
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch breaks coverage. The simple example would be:
```console
$ cat main.c                                                                                                                                                                         flake-rewqork*%=
#include <stdio.h>

int main() {
	printf("Hello\n");
	return 0;
}
$ gcc --coverage main.c                                                                                                                                                              flake-rewqork*%=
$ ./a.out                                                                                                                                                                            flake-rewqork*%=
Hello
$ gcovr .                                                                                                                                                                            flake-rewqork*%=
(ERROR) GCOV produced the following errors processing /home/cynerd/elektroline/template-c/b/a-main.gcda:
	Cannot open source file /nix/store/3MMVGB08QY8N6N37MNPRF77FNP4RSSI9-glibc-2.38-27-dev/include/bits/stdio2.h

	(gcovr could not infer a working directory that resolved it.)
To ignore this error use option --gcov-ignore-errors=no_working_dir_found.
Traceback (most recent call last):
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 80, in worker
    work(*args, **kwargs)
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/gcov.py", line 351, in process_datafile
    raise RuntimeError(errors_output)
RuntimeError: GCOV produced the following errors processing /home/cynerd/elektroline/template-c/b/a-main.gcda:
	Cannot open source file /nix/store/3MMVGB08QY8N6N37MNPRF77FNP4RSSI9-glibc-2.38-27-dev/include/bits/stdio2.h

	(gcovr could not infer a working directory that resolved it.)
To ignore this error use option --gcov-ignore-errors=no_working_dir_found.
Traceback (most recent call last):
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 80, in worker
    work(*args, **kwargs)
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/gcov.py", line 351, in process_datafile
    raise RuntimeError(errors_output)
RuntimeError: GCOV produced the following errors processing /home/cynerd/elektroline/template-c/b/a-main.gcda:
	Cannot open source file /nix/store/3MMVGB08QY8N6N37MNPRF77FNP4RSSI9-glibc-2.38-27-dev/include/bits/stdio2.h

	(gcovr could not infer a working directory that resolved it.)
To ignore this error use option --gcov-ignore-errors=no_working_dir_found.
(ERROR) Uncaught EXCEPTION
Traceback (most recent call last):
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/bin/.gcovr-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/__main__.py", line 328, in main
    covdata = collect_coverage_from_gcov(options)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/__main__.py", line 380, in collect_coverage_from_gcov
    with Workers(
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 173, in __exit__
    self.wait()
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 164, in wait
    raise self.exceptions[0][1]
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/__main__.py", line 387, in collect_coverage_from_gcov
    contexts = pool.wait()
               ^^^^^^^^^^^
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 164, in wait
    raise self.exceptions[0][1]
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/workers.py", line 80, in worker
    work(*args, **kwargs)
  File "/nix/store/8dn974lnyrn3qgbmckax1s8wmdjbzh6r-python3.11-gcovr-6.0/lib/python3.11/site-packages/gcovr/gcov.py", line 351, in process_datafile
    raise RuntimeError(errors_output)
RuntimeError: GCOV produced the following errors processing /home/cynerd/elektroline/template-c/b/a-main.gcda:
	Cannot open source file /nix/store/3MMVGB08QY8N6N37MNPRF77FNP4RSSI9-glibc-2.38-27-dev/include/bits/stdio2.h

	(gcovr could not infer a working directory that resolved it.)
To ignore this error use option --gcov-ignore-errors=no_working_dir_found.
```
Edit: @symphorien just for my curiosoty, why isn't stripping enough?
