From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 22:56:22 +0000
Message-ID: <304943.c2071087584@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071087584
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Traceback (most recent call last):
> > File "/nix/store/wc7naslg3lrndynvldgspxks1sipfvp4-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/windows/runner_panel.py", line 147, in eventFilter
> > if event.type() == QEvent.KeyPress and event.key() == Qt.Key_Escape:
> > ^^^^^^^^^
> > AttributeError: 'PySide6.QtCore.QEvent' object has no attribute 'key'
> 
> did you press gui/ctrl/alt at all while it was running? havent figured out why yet but if i hit any modifier key while its running, it crashes the gui
> 
> re upstreaming, id have to think of a clean way that some of these nix-specific patches could go cleanly into main rimsort, but figured that could be handled after everything here is working
> 
> next up figure out why gui crashes any time i hit a modifier key 😭

Environmental variables, maybe for upstreaming the patches like an env variable for ``isNixOS``, and that changes a few paths?
Also, yeah pressing keys broke it lol. Now it does work, but the mod doesn't actually get put into the mod folder? 
![image](https://github.com/NixOS/nixpkgs/assets/97130632/29ee0e3c-ea2c-43c1-ac4f-a53831e2d0d2)
