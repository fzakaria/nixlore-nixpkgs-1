From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Mon, 28 Apr 2025 00:31:43 +0000
Message-ID: <402220.c2833729761@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2833729761
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @keenanweaver Haven't encountered that error yet, but I believe all processes called by `subprocess` should be fixed now that I moved them to the `propagatedBuildInputs` with the latest change.

Yep, working better now. However, I am seeing other errors.

When starting a native Linux game:
```
GAMEID=ascii-sector UMU_NO_PROTON=1 "/nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run" "/home/keenan/Games/ascii-sector/asciisec"
Linux Native
PROTONFIXES_DISABLE=1 WINEPREFIX="/home/keenan/Games/faugus/default" GAMEID=ascii-sector UMU_NO_PROTON=1 "/nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run" "/home/keenan/Games/ascii-sector/asciisec"
INFO: umu-launcher version 1.2.6 (3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20250322])
INFO: steamrt3 is up to date
Traceback (most recent call last):
  File "/nix/store/lp93bsi03sjpwwy1by61nam97pmg1prd-python3.12-umu-launcher-unwrapped-1.2.6/bin/.umu-run-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/lp93bsi03sjpwwy1by61nam97pmg1prd-python3.12-umu-launcher-unwrapped-1.2.6/lib/python3.12/site-packages/umu/__main__.py", line 90, in main
    return umu_run(args)
           ^^^^^^^^^^^^^
  File "/nix/store/lp93bsi03sjpwwy1by61nam97pmg1prd-python3.12-umu-launcher-unwrapped-1.2.6/lib/python3.12/site-packages/umu/umu_run.py", line 884, in umu_run
    set_env(env, args)
  File "/nix/store/lp93bsi03sjpwwy1by61nam97pmg1prd-python3.12-umu-launcher-unwrapped-1.2.6/lib/python3.12/site-packages/umu/umu_run.py", line 166, in set_env
    pfx: Path = Path(env["WINEPREFIX"]).expanduser().resolve(strict=True)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/pathlib.py", line 1240, in resolve
    s = self._flavour.realpath(self, strict=strict)
```
(This particular game is one that probably needs an FHSEnv to work properly on NixOS. I think, like the rest of the Wine/Proton runners in nixpkgs, it might be best to make one for this launcher.)

When doing a Battle.net install and run (same for EA App, Uplay, etc.):
```
Using UMU-Proton Latest
PROTONFIXES_DISABLE=1 WINE_SIMULATE_WRITECOPY=1 WINEPREFIX='/home/keenan/Games/faugus/battlenet' GAMEID=battlenet PROTONPATH= /nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run '/home/keenan/faugus_temp/Battle.net-Setup.exe' --installpath='C:\Program Files (x86)\Battle.net' --lang=enUS
Components are up to date.
INFO: umu-launcher version 1.2.6 (3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20250322])
INFO: steamrt3 is up to date
Traceback (most recent call last):
  File "/nix/store/lp93bsi03sjpwwy1by61nam97pmg1prd-python3.12-umu-launcher-unwrapped-1.2.6/bin/.umu-run-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
Battle.net installed.
WINEPREFIX="/home/keenan/Games/faugus/battlenet" GAMEID=battlenet WINE_SIMULATE_WRITECOPY=1 "/nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run" "/home/keenan/Games/faugus/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net.exe"
Traceback (most recent call last):
  File "/nix/store/mrm9h0n8gczbbnfqazz81f2zsqrg9dmq-faugus-launcher-1.4.4/bin/.faugus-launcher-wrapped", line 1542, in on_button_play_clicked
    self.processo = subprocess.Popen([sys.executable, faugus_run_path, command], cwd=game_directory)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/subprocess.py", line 1028, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/subprocess.py", line 1963, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/home/keenan/Games/faugus/battlenet/drive_c/Program Files (x86)/Battle.net'
```
I've set the default 'runner' to UMU-Proton Latest.
