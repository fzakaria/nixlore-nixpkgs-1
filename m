From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Fri, 17 Nov 2023 22:45:40 +0000
Message-ID: <267259.c1817215322@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1817215322
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it's broken with 2FA. The code is correct and I do get a login notification by mail.

![image](https://github.com/NixOS/nixpkgs/assets/844222/3ff996a6-ab89-4ec4-94ba-a01230a96682)

Subsequent attempts to enter another 2FA code result in error:

![image](https://github.com/NixOS/nixpkgs/assets/844222/cc6611b3-bfa7-4352-a1b7-9417ec27b190)

Further attempts to launch `protonvpn-app` crash with:
```
protonvpn-app
2023-11-17T22:44:46.716756 | proton.vpn.app.gtk.app:58 | INFO | APP:PROCESS_START | self=<app.App object at 0x7f5c59664e00 (proton+vpn+app+gtk+app+App at 0x26f7ff0)>
Traceback (most recent call last):
  File "/nix/store/xg1a49m7460v1lx686v59179cqzwjn3y-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/app.py", line 97, in do_activate
    self.tray_indicator = self._build_tray_indicator_if_possible(
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xg1a49m7460v1lx686v59179cqzwjn3y-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/app.py", line 198, in _build_tray_indicator_if_possible
    return TrayIndicator(controller, main_window)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xg1a49m7460v1lx686v59179cqzwjn3y-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/widgets/main/tray_indicator.py", line 118, in __init__
    self._menu = self._build_menu()
                 ^^^^^^^^^^^^^^^^^^
  File "/nix/store/xg1a49m7460v1lx686v59179cqzwjn3y-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/widgets/main/tray_indicator.py", line 221, in _build_menu
    if self._controller.user_logged_in:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xg1a49m7460v1lx686v59179cqzwjn3y-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/controller.py", line 119, in user_logged_in
    return self._api.is_user_logged_in()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w1fn9nriinbvr7cwrngb6lngp6m7cfnp-python3.11-proton-vpn-api-core-0.20.1/lib/python3.11/site-packages/proton/vpn/core/api.py", line 73, in is_user_logged_in
    return self._session_holder.session.logged_in
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w1fn9nriinbvr7cwrngb6lngp6m7cfnp-python3.11-proton-vpn-api-core-0.20.1/lib/python3.11/site-packages/proton/vpn/core/session.py", line 76, in session
    self._session = self._proton_sso.get_default_session(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pwiqf3zy1rp86wa3iikaiyw4bzjckv92-python3.11-proton-core-0.1.15/lib/python3.11/site-packages/proton/sso/sso.py", line 192, in get_default_session
    sessions = self.sessions
               ^^^^^^^^^^^^^
  File "/nix/store/pwiqf3zy1rp86wa3iikaiyw4bzjckv92-python3.11-proton-core-0.1.15/lib/python3.11/site-packages/proton/sso/sso.py", line 133, in sessions
    keyring_index = keyring[self.__keyring_index_name()]
                    ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pwiqf3zy1rp86wa3iikaiyw4bzjckv92-python3.11-proton-core-0.1.15/lib/python3.11/site-packages/proton/keyring/_base.py", line 65, in __getitem__
    return self._get_item(key)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bx86g5443x7900fga3hss4h4zivynsx5-python3.11-proton-keyring-linux-0.0.1/lib/python3.11/site-packages/proton/keyring_linux/core/keyring_linux.py", line 45, in _get_item
    stored_data = self.__keyring_backend.get_password(
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bpn2l8wlqvsrzblhvsx464qlq99j6061-python3.11-keyring-24.2.0/lib/python3.11/site-packages/keyring/backends/SecretService.py", line 83, in get_password
    return item.get_secret().decode('utf-8')
           ^^^^^^^^^^^^^^^^^
  File "/nix/store/ghj811xzk3w935q4gx5yr4irz4dw107n-python3.11-secretstorage-3.3.3/lib/python3.11/site-packages/secretstorage/item.py", line 100, in get_secret
    secret, = self._item.call('GetSecret', 'o', self.session.object_path)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ghj811xzk3w935q4gx5yr4irz4dw107n-python3.11-secretstorage-3.3.3/lib/python3.11/site-packages/secretstorage/util.py", line 63, in call
    return self.send_and_get_reply(msg)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ghj811xzk3w935q4gx5yr4irz4dw107n-python3.11-secretstorage-3.3.3/lib/python3.11/site-packages/secretstorage/util.py", line 48, in send_and_get_reply
    raise DBusErrorResponse(resp_msg)
jeepney.wrappers.DBusErrorResponse: [com.dubstepdish.dbus.next.ServiceError] ('The service interface raised an error: \'NoneType\' object has no attribute \'encode\'.\n[\'  File "/nix/store/46vwq1km9vmb32k0b7blk0j57ygjscjx-python3.11-dbus-next-0.2.3/lib/python3.11/site-packages/dbus_next/aio/message_bus.py", line 351, in done\\n    result = fut.result()\\n             ^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/item.py", line 103, in GetSecret\\n    return await self._get_secret(session)\\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/item.py", line 58, in _get_secret\\n    return await self.service._encode_secret(session, password)\\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/service.py", line 102, in _encode_secret\\n    return await session._encode_secret(password)\\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/common/tools.py", line 7, in wraps\\n    return await loop.run_in_executor(None, lambda: f(*args, **kwargs))\\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/concurrent/futures/thread.py", line 58, in run\\n    result = self.fn(*self.args, **self.kwargs)\\n             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/common/tools.py", line 7, in <lambda>\\n    return await loop.run_in_executor(None, lambda: f(*args, **kwargs))\\n                                                    ^^^^^^^^^^^^^^^^^^\\n\', \'  File "/nix/store/w0vr4j88ycdrniyryx8zpsj6iyy9kg4p-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/session.py", line 41, in _encode_secret\\n    password = password.encode("utf8")\\n               ^^^^^^^^^^^^^^^\\n\']',)
```
