From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.famous-quotes-nvim: init at 2025-05-07
Date: Wed, 07 May 2025 06:23:58 +0000
Message-ID: <404844.c2857251079@nixpkgs.nixlore.dev>
In-Reply-To: <404844@nixpkgs.nixlore.dev>
References: <404844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404844#issuecomment-2857251079
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage I did run that command: `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "mahyarmirrashed/famous-quotes.nvim"'` I had found it in the documentation. Regarding the description, sure, will do now.
>
> Ok good! I am also experiencing some issues on my side...
>
> ```
> ❯ vim-plugins-updater add mahyarmirrashed/famous-quotes.nvim
> path is '/nix/store/3wczhikbc26yx63292m5bj8812dph7sy-dc493abfb51581b6716986b4311c367c6a100bab.tar.gz'
> HTTP Error 429: Too Many Requests, Retrying in 3 seconds...
> HTTP Error 429: Too Many Requests, Retrying in 3 seconds...
> HTTP Error 429: Too Many Requests, Retrying in 6 seconds...
> HTTP Error 429: Too Many Requests, Retrying in 6 seconds...
> HTTP Error 429: Too Many Requests, Retrying in 12 seconds...
> HTTP Error 429: Too Many Requests, Retrying in 12 seconds...
> 2 of 1664 were checked
> Traceback (most recent call last):
>   File "/nix/store/4i2xz1mj0p4iccgg4ycbw9kfcswrcxys-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 187, in <module>
>     main()
>   File "/nix/store/4i2xz1mj0p4iccgg4ycbw9kfcswrcxys-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 183, in main
>     editor.run()
>   File "/nix/store/xibmvar7r9228dhpgl5bbzpq5r5n26s5-pluginupdate-py/pluginupdate.py", line 691, in run
>     getattr(self, command)(args)
>   File "/nix/store/xibmvar7r9228dhpgl5bbzpq5r5n26s5-pluginupdate-py/pluginupdate.py", line 402, in add
>     update()
>   File "/nix/store/xibmvar7r9228dhpgl5bbzpq5r5n26s5-pluginupdate-py/pluginupdate.py", line 538, in update
>     results = self.merge_results(current_plugins, results)
>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/xibmvar7r9228dhpgl5bbzpq5r5n26s5-pluginupdate-py/pluginupdate.py", line 561, in merge_results
>     result[plugin.normalized_name] = (plugin_desc, plugin, redirect)
>            ^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/tempfile.py", line 494, in __getattr__
>     a = getattr(file, name)
>         ^^^^^^^^^^^^^^^^^^^
> AttributeError: 'HTTPResponse' object has no attribute 'normalized_name'
> ```
>
> Maybe GitHub is unstable right now.

Interesting, that is exactly what I was experiencing just a second ago when I tried running `nix-shell -p vimPluginsUpdater --run vim-plugins-updater` to generate the `generated.nix`...
