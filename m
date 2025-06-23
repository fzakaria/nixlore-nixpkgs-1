From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 19:25:12 +0000
Message-ID: <405793.c2997697098@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2997697098
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `po4a` (tests fail, bisect points at `gettext` update):

```
$ nix build --no-link -f. po4a -L
...
t/cfg-args.t .......... 7/?
    #   Failed test 'Provided command (retcode: 256)'
    #   at t/Testhelper.pm line 143.
    # Produced file tmp/cfg/windows-CRLF/_cmd_output:
    #   --- cfg/windows-CRLF/single-uptodate.fr.po      2024-06-17 20:10:48.000000000 +0000
    #   +++ tmp/cfg/windows-CRLF/single-uptodate.fr.po  2025-06-23 19:21:55.631979428 +0000
    #   @@ -2,7 +2,7 @@
    #    # Copyright (C) 2020 Free Software Foundation, Inc.
    #    # This file is distributed under the same license as the po package.
    #    # Automatically generated, 2020.
    #   -#
    #   +#
    #    msgid ""
    #    msgstr ""
    #    "Project-Id-Version: po 4a\n"
    # (end of tmp/cfg/windows-CRLF/_cmd_output)
    # -------------------------------------------------------------
...
```
