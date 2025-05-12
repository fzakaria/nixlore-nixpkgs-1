From: "panurg" <panurg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages311.bugwarrior not working
Date: Mon, 12 May 2025 17:53:16 +0000
Message-ID: <353713.c2873465325@nixpkgs.nixlore.dev>
In-Reply-To: <353713@nixpkgs.nixlore.dev>
References: <353713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353713#issuecomment-2873465325
X-GitHub-Login: panurg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.12 package also does not work:
``` console
~ ❯ bugwarrior-pull --dry-run
Traceback (most recent call last):
  File "/nix/store/hnagvjf6ibwjvacjbxjlfhf23a3xdkfv-python3.12-bugwarrior-1.8.0/bin/.bugwarrior-pull-wrapped", line 9, in <module>
    sys.exit(pull())
             ^^^^^^
  File "/nix/store/mjsdffm6i6w4hgyxp5i576fv8dc54qqg-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mjsdffm6i6w4hgyxp5i576fv8dc54qqg-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1078, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/mjsdffm6i6w4hgyxp5i576fv8dc54qqg-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mjsdffm6i6w4hgyxp5i576fv8dc54qqg-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hnagvjf6ibwjvacjbxjlfhf23a3xdkfv-python3.12-bugwarrior-1.8.0/lib/python3.12/site-packages/bugwarrior/command.py", line 62, in pull
    config = _try_load_config(main_section, interactive)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hnagvjf6ibwjvacjbxjlfhf23a3xdkfv-python3.12-bugwarrior-1.8.0/lib/python3.12/site-packages/bugwarrior/command.py", line 35, in _try_load_config
    return load_config(main_section, interactive)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hnagvjf6ibwjvacjbxjlfhf23a3xdkfv-python3.12-bugwarrior-1.8.0/lib/python3.12/site-packages/bugwarrior/config.py", line 235, in load_config
    config.readfp(codecs.open(path, "r", "utf-8",))
    ^^^^^^^^^^^^^
AttributeError: 'BugwarriorConfigParser' object has no attribute 'readfp'. Did you mean: 'read'?
```
