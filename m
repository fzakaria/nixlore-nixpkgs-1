From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Fri, 08 Dec 2023 13:18:05 +0000
Message-ID: <268553.c1847153598@nixpkgs.nixlore.dev>
In-Reply-To: <268553@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#issuecomment-1847153598
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

daily@nixos ~> zapzap
QPixmap::scaled: Pixmap is a null pixmap
QSystemTrayIcon::setVisible: No Icon set
Traceback (most recent call last):
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/bus.py", line 177, in activate_name_owner
    return self.get_name_owner(bus_name)
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/bus.py", line 361, in get_name_owner
    return self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.freedesktop.Notifications': no such name

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/bin/.zapzap-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/__main__.py", line 88, in main
    window = MainWindow(app)
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/controllers/main_window.py", line 40, in __init__
    self.zapHome = Home()
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/controllers/home.py", line 22, in __init__
    self.loadUsers()
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/controllers/home.py", line 30, in loadUsers
    button = UserContainer(self, user)
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/controllers/user_container.py", line 45, in __init__
    self.browser = Browser(user.id, self)
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/engine/browser.py", line 23, in __init__
    dbus.init(__appname__)
  File "/nix/store/jwl0zvzhwkximmgm536h3pk1lsy60dyf-zapzap-4.5.5.2/lib/python3.10/site-packages/zapzap/services/dbus_notify.py", line 55, in init
    proxy = bus.get_object(name, path)
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/bus.py", line 241, in get_object
    return self.ProxyObjectClass(self, bus_name, object_path,
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/proxies.py", line 250, in __init__
    self._named_service = conn.activate_name_owner(bus_name)
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/bus.py", line 182, in activate_name_owner
    self.start_service_by_name(bus_name)
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/bus.py", line 277, in start_service_by_name
    return (True, self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
  File "/nix/store/7q95dlv8fhhdzgny7qll02g3m97g66ca-python3.10-dbus-python-1.2.18/lib/python3.10/site-packages/dbus/connection.py", line 652, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files

I get this error when trying to run your script
