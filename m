From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Thu, 11 Apr 2024 16:22:37 +0000
Message-ID: <301557.c2050064561@nixpkgs.nixlore.dev>
In-Reply-To: <301557@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#issuecomment-2050064561
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work:
```
=> ./result/bin/wlrlui 
Traceback (most recent call last):
  File "/nix/store/ablv4jas0wnyaya6qdcy00a11pjf07zp-wlr-layout-ui-1.4.3/bin/.wlrlui-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ablv4jas0wnyaya6qdcy00a11pjf07zp-wlr-layout-ui-1.4.3/lib/python3.11/site-packages/wlr_layout_ui/__init__.py", line 56, in main
    load()
  File "/nix/store/ablv4jas0wnyaya6qdcy00a11pjf07zp-wlr-layout-ui-1.4.3/lib/python3.11/site-packages/wlr_layout_ui/screens.py", line 92, in load
    load_from_hyprctl()
  File "/nix/store/ablv4jas0wnyaya6qdcy00a11pjf07zp-wlr-layout-ui-1.4.3/lib/python3.11/site-packages/wlr_layout_ui/screens.py", line 53, in load_from_hyprctl
    modes = [Mode(*_parseMode(m)) for m in monitor["availableModes"]]
                                           ~~~~~~~^^^^^^^^^^^^^^^^^^
KeyError: 'availableModes'
```
Also you've not installed their desktop file (or create one yourself) https://github.com/fdev31/wlr-layout-ui/blob/main/files/wlr-layout-ui.desktop
