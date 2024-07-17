From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Wed, 17 Jul 2024 08:04:40 +0000
Message-ID: <312050.c2232687447@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2232687447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto

I'm having some trouble with adding it as a lua module. There's animation.nvim [on luarocks](https://luarocks.org/modules/neorocks/animation.nvim), however using any of these for luarocks-packages.csv makes the updater crash:
```csv
name,rockspec,ref,server,version,luaversion,maintainers
animation.nvim,,,,,,
```
or
```csv
name,rockspec,ref,server,version,luaversion,maintainers
animation.nvim,,,,,,neorocks
```
Crash log of luarocks-packages-updater
```console
nixpkgs ❯ nix run nixpkgs#luarocks-packages-updater                             
can't find suitable rockspec for 'animation.nvim'

Error: No results matching query were found for Lua 5.2.
Traceback (most recent call last):
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 222, in <module>
    main()
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 218, in main
    editor.run()
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/lib/pluginupdate.py", line 567, in run
    getattr(self, command)(args)
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 101, in update
    update_plugins(self, args)
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/lib/pluginupdate.py", line 792, in update_plugins
    redirects = update()
                ^^^^^^^^
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 138, in update
    results = pool.map(_prefetch, sorted_plugin_specs)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/multiprocessing/pool.py", line 367, in map
    return self._map_async(func, iterable, mapstar, chunksize).get()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/multiprocessing/pool.py", line 774, in get
    raise self._value
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/multiprocessing/pool.py", line 48, in mapstar
    return list(map(*args))
           ^^^^^^^^^^^^^^^^
  File "/nix/store/lp65ygjnlw78hmnvz2iw4i3zl2c4wa7h-luarocks-packages-updater-0.1/bin/..luarocks-packages-updater-wrapped-wrapped", line 204, in generate_pkg_nix
    output = subprocess.check_output(cmd, text=True)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['luarocks', 'nix', '--maintainers=neorocks', 'animation.nvim']' returned non-zero exit status 1.
```
Main part of the error:
```console
can't find suitable rockspec for 'animation.nvim'
Error: No results matching query were found for Lua 5.2.
```
(I tried to debug it, but I just don't understand the script: why is it trying to start a subprocess with `['luarocks', 'nix', ...]`? `luarocks` command doesn't have a `nix` subcommand.)
