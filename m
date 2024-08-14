From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yt-dlp-dearrow
Date: Wed, 14 Aug 2024 13:15:32 +0000
Message-ID: <329748.c2288711877@nixpkgs.nixlore.dev>
In-Reply-To: <329748@nixpkgs.nixlore.dev>
References: <329748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329748#issuecomment-2288711877
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's _technically_ packaged, yes, but it's currently unusable:
```
$ yt-dlp --use-postprocessor DeArrow:when=pre_process
Traceback (most recent call last):
  File "/nix/store/b5wz4vi8paggp19ni0395yzrna3as10z-yt-dlp-2024.8.6/bin/.yt-dlp-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/b5wz4vi8paggp19ni0395yzrna3as10z-yt-dlp-2024.8.6/lib/python3.12/site-packages/yt_dlp/__init__.py", line 1081, in main
    _exit(*variadic(_real_main(argv)))
                    ^^^^^^^^^^^^^^^^
  File "/nix/store/b5wz4vi8paggp19ni0395yzrna3as10z-yt-dlp-2024.8.6/lib/python3.12/site-packages/yt_dlp/__init__.py", line 979, in _real_main
    with YoutubeDL(ydl_opts) as ydl:
         ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b5wz4vi8paggp19ni0395yzrna3as10z-yt-dlp-2024.8.6/lib/python3.12/site-packages/yt_dlp/YoutubeDL.py", line 809, in __init__
    get_postprocessor(pp_def.pop('key'))(self, **pp_def),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b5wz4vi8paggp19ni0395yzrna3as10z-yt-dlp-2024.8.6/lib/python3.12/site-packages/yt_dlp/postprocessor/__init__.py", line 42, in get_postprocessor
    return globals()[key + 'PP']
           ~~~~~~~~~^^^^^^^^^^^^
KeyError: 'DeArrowPP'
```
So it'll probably need SMTH like `wrapOBS` (for yt-dlp itself) to actually work.
