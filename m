From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 25 Sep 2024 20:54:31 +0000
Message-ID: <343204.c2375239953@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2375239953
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the changes sadly breaks the settings dialog in the app - so there is still an issue when testing:

```
2024-09-25T20:52:15.683822 | proton.vpn.app.gtk.widgets.main.exception_handler:175 | CRITICAL | APP:CRASH | Unexpected error.
Traceback (most recent call last):
  File "/nix/store/m6khr02ywcjdilxg47q3kz24pfhpsxsj-protonvpn-gui-4.5.0/lib/python3.12/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/settings/settings_window.py", line 83, in _build_ui
    self._connection_settings.build_ui()
  File "/nix/store/m6khr02ywcjdilxg47q3kz24pfhpsxsj-protonvpn-gui-4.5.0/lib/python3.12/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/settings/connection_settings.py", line 65, in build_ui
    self.build_protocol()
  File "/nix/store/m6khr02ywcjdilxg47q3kz24pfhpsxsj-protonvpn-gui-4.5.0/lib/python3.12/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/settings/connection_settings.py", line 131, in build_protocol
    available_protocols = self._controller.get_available_protocols()
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m6khr02ywcjdilxg47q3kz24pfhpsxsj-protonvpn-gui-4.5.0/lib/python3.12/site-packages/proton/vpn/app/gtk/controller.py", line 374, in get_available_protocols
    available_protocols = self._connector.get_available_protocols_for_backend(
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/04096m27zmaxpny3h9a06arrh8jzxz3w-python3.12-proton-vpn-api-core-0.33.12/lib/python3.12/site-packages/proton/vpn/core/connection.py", line 322, in get_available_protocols_for_backend
    supported_protocols = Loader.get_all(backend_class.backend)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v57c8fwcaw1pvb7wg8vb6hc4nwzklm04-python3.12-proton-core-0.3.3/lib/python3.12/site-packages/proton/loader/loader.py", line 178, in get_all
    raise RuntimeError("Loader error : found 2 modules with same name (that would create security issues)")
RuntimeError: Loader error : found 2 modules with same name (that would create security issues)
```

I tried to remove `proton-vpn-local-agent` for `protonvpn-gui` but that didn't help. I will check with the team if there are other relevant changes in v4.5.0
