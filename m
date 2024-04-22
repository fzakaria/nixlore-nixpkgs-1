From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 22:44:45 +0000
Message-ID: <304943.c2071073029@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071073029
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Traceback (most recent call last):
>   File "/nix/store/wc7naslg3lrndynvldgspxks1sipfvp4-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/windows/runner_panel.py", line 147, in eventFilter
>     if event.type() == QEvent.KeyPress and event.key() == Qt.Key_Escape:
>                                            ^^^^^^^^^
> AttributeError: 'PySide6.QtCore.QEvent' object has no attribute 'key'

did you press gui/ctrl/alt at all while it was running? havent figured out why yet but if i hit any modifier key while its running, it crashes the gui

re upstreaming, id have to think of a clean way that some of these nix-specific patches could go cleanly into main rimsort, but figured that could be handled after everything here is working

next up figure out why gui crashes any time i hit a modifier key :sob: 

try again and be very careful to not press ANYTHING and see if it works.

might be something with differing versions of pyside6 in nix vs what the project is using, seems like the check `event.type() == QEvent.KeyPress and event.key()` isn't working as intended in our version

edit: i think its any key actually not just a modifier.
