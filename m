From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.9.0 -> 3.10
Date: Fri, 03 May 2024 12:00:57 +0000
Message-ID: <282167.c2092868950@nixpkgs.nixlore.dev>
In-Reply-To: <282167@nixpkgs.nixlore.dev>
References: <282167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282167#issuecomment-2092868950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests are still broken. Not sure why it thinks there are old schemas:
```
machine # Guake not running, starting it
machine # Loading Gnome schema from: /nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/share/gsettings-schemas/guake-3.10/glib-2.0/schemas/
machine # Schema from old guake version detected, regenerating schema
machine # Traceback (most recent call last):
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 177, in activate_name_owner
machine #     return self.get_name_owner(bus_name)
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 361, in get_name_owner
machine #     return self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
machine #     reply_message = self.send_message_with_reply_and_block(
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.guake3.RemoteControl': no such name
machine # 
machine # During handling of the above exception, another exception occurred:
machine # 
machine # Traceback (most recent call last):
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/main.py", line 479, in main
machine #     remote_object = bus.get_object(DBUS_NAME, DBUS_PATH)
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 241, in get_object
machine #     return self.ProxyObjectClass(self, bus_name, object_path,
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/proxies.py", line 250, in __init__
machine #     self._named_service = conn.activate_name_owner(bus_name)
machine #                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 182, in activate_name_owner
machine #     self.start_service_by_name(bus_name)
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 277, in start_service_by_name
machine #     return (True, self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
machine #                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
machine #     reply_message = self.send_message_with_reply_and_block(
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.guake3.RemoteControl was not provided by any .service files
machine # Compiling schema: /nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/share/gsettings-schemas/guake-3.10/glib-2.0/schemas/
machine # Traceback (most recent call last):
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 177, in activate_name_owner
machine #     return self.get_name_owner(bus_name)
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 361, in get_name_owner
machine #     return self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
machine #     reply_message = self.send_message_with_reply_and_block(
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.guake3.RemoteControl': no such name
machine # 
machine # During handling of the above exception, another exception occurred:
machine # 
machine # Traceback (most recent call last):
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/main.py", line 479, in main
machine #     remote_object = bus.get_object(DBUS_NAME, DBUS_PATH)
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 241, in get_object
machine #     return self.ProxyObjectClass(self, bus_name, object_path,
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/proxies.py", line 250, in __init__
machine #     self._named_service = conn.activate_name_owner(bus_name)
machine #                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 182, in activate_name_owner
machine #     self.start_service_by_name(bus_name)
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/bus.py", line 277, in start_service_by_name
machine #     return (True, self.call_blocking(BUS_DAEMON_NAME, BUS_DAEMON_PATH,
machine #                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/nn0q57qnmfz90nfj3j0pbfjl1ipck1gq-python3.11-dbus-python-1.2.18/lib/python3.11/site-packages/dbus/connection.py", line 652, in call_blocking
machine #     reply_message = self.send_message_with_reply_and_block(
machine #                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.guake3.RemoteControl was not provided by any .service files
machine # 
machine # During handling of the above exception, another exception occurred:
machine # 
machine # Traceback (most recent call last):
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/bin/..guake-wrapped-wrapped", line 34, in <module>
machine #     sys.exit(load_entry_point('guake==3.10', 'console_scripts', 'guake')())
machine #              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/main.py", line 664, in exec_main
machine #     if not main():
machine #            ^^^^^^
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/main.py", line 495, in main
machine #     instance = Guake()
machine #                ^^^^^^^
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/guake_app.py", line 127, in __init__
machine #     try_to_compile_glib_schemas()
machine #   File "/nix/store/w55bvpdggqxc18ca3613xclfadfp5j95-guake-3.10/lib/python3.11/site-packages/guake/paths.py", line 96, in try_to_compile_glib_schemas
machine #     subprocess.check_call(["glib-compile-schemas", "--strict", SCHEMA_DIR])
machine #   File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 408, in check_call
machine #     retcode = call(*popenargs, **kwargs)
machine #               ^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 389, in call
machine #     with Popen(*popenargs, **kwargs) as p:
machine #          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 1026, in __init__
machine #     self._execute_child(args, executable, preexec_fn, close_fds,
machine #   File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 1955, in _execute_child
machine #     raise child_exception_type(errno_num, err_msg, err_filename)
machine # PermissionError: [Errno 13] Permission denied: 'glib-compile-schemas'
machine # [    7.310809] sudo[916]: pam_unix(sudo:session): session closed for user alice
machine: waiting for file '/tmp/term-ran-successfully'
```
