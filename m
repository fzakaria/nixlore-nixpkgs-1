From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.78 -> 5.79
Date: Sun, 24 Nov 2024 17:10:49 +0000
Message-ID: <354965.c2496113063@nixpkgs.nixlore.dev>
In-Reply-To: <354965@nixpkgs.nixlore.dev>
References: <354965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354965#issuecomment-2496113063
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 83b7cf4a00c0052c3467896d333c45df1829a1fe `bluez: 5.78 -> 5.79` broke `python3Packages.python-dbusmock` tests on `x86_64-linux` on `staging` as:
```
$ nix build --no-link -f. python3Packages.python-dbusmock -j1 -L
...
python3.12-python-dbusmock> =================================== FAILURES ===================================
python3.12-python-dbusmock> ____________________________ TestBlueZ5.test_agent _____________________________
python3.12-python-dbusmock> self = <tests.test_bluez5.TestBlueZ5 testMethod=test_agent>
python3.12-python-dbusmock>     def test_agent(self):
python3.12-python-dbusmock>         # Given BlueZ with the AgentManager1 interface
python3.12-python-dbusmock>         bluez = self.dbus_con.get_object("org.bluez", "/org/bluez")
python3.12-python-dbusmock>         # When bluetoothctl is started
python3.12-python-dbusmock>         out = _run_bluetoothctl("list")
python3.12-python-dbusmock>         # Then it reports that the agent was registered
python3.12-python-dbusmock>         if self.bluez5_version >= Version("5.57"):
python3.12-python-dbusmock> >           self.assertIn("Agent registered", out)
python3.12-python-dbusmock> E           AssertionError: 'Agent registered' not found in ['Waiting to connect to bluetoothd...', '\x1b[0m[SIGNAL] org.freedesktop.DBus.Mock.MethodCalled', '\x1b[0mAgent registered', '\x1b[0mlist', '\x1b[0mlist', '\x1b[0mquit', '\x1b[0m']
python3.12-python-dbusmock> tests/test_bluez5.py:567: AssertionError
python3.12-python-dbusmock> ----------------------------- Captured stderr call -----------------------------
python3.12-python-dbusmock> Unable to open mgmt_socket
python3.12-python-dbusmock> =========================== short test summary info ============================
python3.12-python-dbusmock> FAILED tests/test_bluez5.py::TestBlueZ5::test_agent - AssertionError: 'Agent registered' not found in ['Waiting to connect to blu...
python3.12-python-dbusmock> =========== 1 failed, 139 passed, 54 skipped, 3 deselected in 36.10s ===========
```
