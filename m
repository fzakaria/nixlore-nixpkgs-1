From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.1.5 -> 0.2.0
Date: Sun, 21 Jul 2024 17:11:58 +0000
Message-ID: <328788.c2241716150@nixpkgs.nixlore.dev>
In-Reply-To: <328788@nixpkgs.nixlore.dev>
References: <328788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328788#issuecomment-2241716150
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.dasbus`, dependency of `nwg-panel` broke at checkPhase.
```log
 ⋮ 
┃        >     result: Optional[TResult] = func()
┃        > /nix/store/6m4rxk7rn1ncads8mfjp55hxphzyfr2j-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/runner.py:389: in collect
┃        >     return list(collector.collect())
┃        > /nix/store/6m4rxk7rn1ncads8mfjp55hxphzyfr2j-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/unittest.py:90: in collect
┃        >     self.session._fixturemanager.parsefactories(self.newinstance(), self.nodeid)
┃        > /nix/store/6m4rxk7rn1ncads8mfjp55hxphzyfr2j-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/unittest.py:75: in newinstance
┃        >     return self.obj("runTest")
┃        > E   TypeError: Can't instantiate abstract class DBusSpawnedTestCase without an implementation for abstract methods '_get_message_bus', '_get_service'
┃        > =========================== short test summary info ============================
┃        > ERROR tests/lib_dbus.py::AbstractDBusTestCase - TypeError: Can't instantiate abstract class AbstractDBusTestCase without an implementation for abstract methods…
┃        > ERROR tests/lib_dbus.py::DBusThreadedTestCase - TypeError: Can't instantiate abstract class DBusThreadedTestCase without an implementation for abstract methods…
┃        > ERROR tests/lib_dbus.py::DBusSpawnedTestCase - TypeError: Can't instantiate abstract class DBusSpawnedTestCase without an implementation for abstract methods '…
┃        > ERROR tests/test_dbus.py::DBusThreadedTestCase - TypeError: Can't instantiate abstract class DBusThreadedTestCase without an implementation for abstract method…
┃        > ERROR tests/test_unix.py::DBusSpawnedTestCase - TypeError: Can't instantiate abstract class DBusSpawnedTestCase without an implementation for abstract methods …
┃        > !!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
┃        > ============================== 5 errors in 0.25s ===============================
┃        > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
┃        For full logs, run 'nix log /nix/store/vzrcjb7pf670lvfpqg9dn5qigv4h16rs-python3.12-dasbus-unstable-11-10-2022.drv'.
```
