From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Thu, 16 Oct 2025 03:35:30 +0000
Message-ID: <367491.c3409038280@nixpkgs.nixlore.dev>
In-Reply-To: <367491@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#issuecomment-3409038280
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing with this:
```
path '/home/cassidy/Projects/nixpkgs/pkgs/development/python-modules/chime' does not contain a 'flake.nix', searching up
warning: Git tree '/home/cassidy/Projects/nixpkgs' is dirty
Traceback (most recent call last):
  File "/nix/store/ixqsqj4jdp442lkyc5kk0d3pxsrvfzsp-python3.13-chime-0.7-unstable-2023-03-06/bin/.chime-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/ixqsqj4jdp442lkyc5kk0d3pxsrvfzsp-python3.13-chime-0.7-unstable-2023-03-06/lib/python3.13/site-packages/chime.py", line 317, in main
    parser.add_argument("--theme", help=f'either one of {{{", ".join(themes())}}}')
                                                                     ~~~~~~^^
  File "/nix/store/ixqsqj4jdp442lkyc5kk0d3pxsrvfzsp-python3.13-chime-0.7-unstable-2023-03-06/lib/python3.13/site-packages/chime.py", line 165, in themes
    for theme in themes_dir().iterdir()
                 ~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/pathlib/_local.py", line 575, in iterdir
    with os.scandir(root_dir) as scandir_it:
         ~~~~~~~~~~^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/ixqsqj4jdp442lkyc5kk0d3pxsrvfzsp-python3.13-chime-0.7-unstable-2023-03-06/lib/python3.13/site-packages/themes'
```
How can I get the themes to copy over into the derivation?
