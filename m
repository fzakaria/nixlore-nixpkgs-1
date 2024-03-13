From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `Hamster` application crashes upon start-up
Date: Wed, 13 Mar 2024 09:07:25 +0000
Message-ID: <289433.c1993874680@nixpkgs.nixlore.dev>
In-Reply-To: <289433@nixpkgs.nixlore.dev>
References: <289433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289433#issuecomment-1993874680
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated my nix channel and rebuilt, the original error is gone, but the same error I got by using `nix-review pr 290152` is still occurring.
```
[thomas@thomas-desktop:~]$ hamster
'hamster' from package 'hamster' will be run, confirm? [yn]: y
this path will be fetched (0.43 MiB download, 3.11 MiB unpacked):
  /nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3
copying path '/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3' from 'https://cache.nixos.org'...
Traceback (most recent call last):
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 177, in activate_name_owner
    return self.get_name_owner(bus_name)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 361, in get_name_owner
    return self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.gnome.Hamster': no such name

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/bin/.hamster-wrapped", line 150, in on_activate_window
    self._open_window(action.get_name(), data)
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/bin/.hamster-wrapped", line 185, in _open_window
    self.overview_controller = Overview()
                               ^^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/overview.py", line 477, in __init__
    self.find_facts()
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/overview.py", line 531, in find_facts
    self.facts = self.storage.get_facts(start, end, search_terms=search)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/client.py", line 156, in get_facts
    for fact in self.conn.GetFactsJSON(dbus_range, search_terms)]
                ^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/client.py", line 96, in conn
    self._connection = dbus.Interface(self.bus.get_object('org.gnome.Hamster',
                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 241, in get_object
    return self.ProxyObjectClass(self, bus_name, object_path,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/proxies.py", line 250, in __init__
    self._named_service = conn.activate_name_owner(bus_name)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 182, in activate_name_owner
    self.start_service_by_name(bus_name)
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 277, in start_service_by_name
    return (True, self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.Hamster was not provided by any .service files
Traceback (most recent call last):
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 177, in activate_name_owner
    return self.get_name_owner(bus_name)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 361, in get_name_owner
    return self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.gnome.Hamster': no such name

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/bin/.hamster-wrapped", line 150, in on_activate_window
    self._open_window(action.get_name(), data)
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/bin/.hamster-wrapped", line 185, in _open_window
    self.overview_controller = Overview()
                               ^^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/overview.py", line 477, in __init__
    self.find_facts()
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/overview.py", line 531, in find_facts
    self.facts = self.storage.get_facts(start, end, search_terms=search)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/client.py", line 156, in get_facts
    for fact in self.conn.GetFactsJSON(dbus_range, search_terms)]
                ^^^^^^^^^
  File "/nix/store/zqsdns2i957i1l6zxbvldkzpiz5axhb4-hamster-3.0.3/lib/python3.11/site-packages/hamster/client.py", line 96, in conn
    self._connection = dbus.Interface(self.bus.get_object('org.gnome.Hamster',
                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 241, in get_object
    return self.ProxyObjectClass(self, bus_name, object_path,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/proxies.py", line 250, in __init__
    self._named_service = conn.activate_name_owner(bus_name)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 182, in activate_name_owner
    self.start_service_by_name(bus_name)
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 277, in start_service_by_name
    return (True, self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ll9563yf57hvx8p7xrhvqpb4b3syviq6-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.Hamster was not provided by any .service files
```
