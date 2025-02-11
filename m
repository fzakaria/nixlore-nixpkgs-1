From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isponsorblocktv: relaxed aiohttp dependency causes runtime error
Date: Tue, 11 Feb 2025 12:45:33 +0000
Message-ID: <370525.c2650719148@nixpkgs.nixlore.dev>
In-Reply-To: <370525@nixpkgs.nixlore.dev>
References: <370525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370525#issuecomment-2650719148
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this:
```console
~ ❯ nix run nixpkgs/9f94733#isponsorblocktv
Could not load config file
Blank config file created
No devices found, please add at least one device
Exiting in 10 seconds...
```
Edit: oops, forgot to read I also need to create a config. I can reproduce it with `setup-cli` argument:
```console
~ ❯ nix shell nixpkgs/9f94733#isponsorblocktv --command iSponsorBlockTV setup-cli
Could not load config file
Blank config file created
Welcome to the iSponsorBlockTV cli setup wizard
Traceback (most recent call last):
  File "/nix/store/1zmihqw6gy45h548nzly6f4pb7b3ipk6-iSponsorBlockTV-2.2.1/bin/.iSponsorBlockTV-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/1zmihqw6gy45h548nzly6f4pb7b3ipk6-iSponsorBlockTV-2.2.1/lib/python3.12/site-packages/iSponsorBlockTV/__main__.py", line 5, in main
    helpers.app_start()
  File "/nix/store/1zmihqw6gy45h548nzly6f4pb7b3ipk6-iSponsorBlockTV-2.2.1/lib/python3.12/site-packages/iSponsorBlockTV/helpers.py", line 218, in app_start
    cli(obj={})
  File "/nix/store/llxkii0z5j7fz1w70hp9h5g9ds0s8352-python3.12-rich-click-1.8.3/lib/python3.12/site-packages/rich_click/rich_command.py", line 367, in __call__
    return super().__call__(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llxkii0z5j7fz1w70hp9h5g9ds0s8352-python3.12-rich-click-1.8.3/lib/python3.12/site-packages/rich_click/rich_command.py", line 152, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1688, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/decorators.py", line 33, in new_func
    return f(get_current_context(), *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1zmihqw6gy45h548nzly6f4pb7b3ipk6-iSponsorBlockTV-2.2.1/lib/python3.12/site-packages/iSponsorBlockTV/helpers.py", line 182, in setup_cli
    config_setup.main(config, ctx.obj["debug"])
  File "/nix/store/1zmihqw6gy45h548nzly6f4pb7b3ipk6-iSponsorBlockTV-2.2.1/lib/python3.12/site-packages/iSponsorBlockTV/config_setup.py", line 74, in main
    web_session = aiohttp.ClientSession()
                  ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wh2mpix7nlnlnhqbkryp0nisbbhx0ilm-python3.12-aiohttp-3.10.10/lib/python3.12/site-packages/aiohttp/client.py", line 298, in __init__
    loop = loop or asyncio.get_running_loop()
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
RuntimeError: no running event loop
```
