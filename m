From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 24.2.0 -> 24.2.1
Date: Wed, 14 Feb 2024 08:45:59 +0000
Message-ID: <288539.c1943310380@nixpkgs.nixlore.dev>
In-Reply-To: <288539@nixpkgs.nixlore.dev>
References: <288539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288539#issuecomment-1943310380
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it to work locally too with `machine.wait_for_text` on the main window, but `machine.wait_for_text`seems to work on the welcome dialog. Maybe it takes too long to OCR the main window, or the font is too small for some reason?

`machine.wait_for_window` doesn't work too, because you need to be root to access X:

```
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # Authorization required, but no authorization protocol specified
machine #
machine # xwininfo: error: unable to open display ":0.0"
machine: output:
Test "Finish first-run wizard" failed with error: "command `xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'` failed (exit code 1)"
```
