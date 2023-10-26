From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Thu, 26 Oct 2023 12:14:28 +0000
Message-ID: <263375.c1780994306@nixpkgs.nixlore.dev>
In-Reply-To: <263375@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#issuecomment-1780994306
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a NixOS test, but am running into a strange failure in the code that should extract the return code: https://github.com/NixOS/nixpkgs/blob/f0f5af262cd2d45cc8d5425a5b707bc23eb3f06c/nixos/lib/test-driver/test_driver/machine.py#L612-L614

Note that I would like to use `systemd-run` instead of `sudo` to connect to DBus. The command works locally on my machine. I tried modifying it, but am really puzzled, and would appreciate any help fixing this. Thank you!

Edit: Turns out that `systemd-run --pipe` seems to be incompatible with the stdio handling of the NixOS testing library.

Log output of failing test.
<pre>
$ nix log '/nix/store/02bi36g2cjvza4q6x53ill5xj9nkga53-vm-test-run-benchexec.drv^*' | tail -n 48
(finished: waiting for unit multi-user.target, in 7.51 seconds)
benchexec # [    7.257393] systemd[1]: Started systemd-stdio-bridge -punix:path=${XDG_RUNTIME_DIR}/bus.
benchexec # [    7.273501] (o-bridge)[973]: pam_unix(login:session): session opened for user alice(uid=1000) by (uid=0)
benchexec # [    7.289689] systemd[1]: Created slice Slice /user/1000.
benchexec # [    7.290994] systemd[1]: Starting User Runtime Directory /run/user/1000...
benchexec # [    7.304226] systemd[1]: Finished User Runtime Directory /run/user/1000.
benchexec # [    7.308417] systemd[1]: Starting User Manager for UID 1000...
benchexec # [    7.316750] (systemd)[977]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
benchexec # [    7.407299] systemd[977]: Queued start job for default target Main User Target.
benchexec # [    7.412111] systemd[977]: Created slice User Application Slice.
benchexec # [    7.412612] systemd[977]: Reached target Paths.
benchexec # [    7.413012] systemd[977]: Reached target Timers.
benchexec # [    7.414486] systemd[977]: Starting D-Bus User Message Bus Socket...
benchexec # [    7.427520] systemd[977]: Listening on D-Bus User Message Bus Socket.
benchexec # [    7.428156] systemd[977]: Reached target Sockets.
benchexec # [    7.428542] systemd[977]: Reached target Basic System.
benchexec # [    7.430077] systemd[1]: Started User Manager for UID 1000.
benchexec # [    7.437569] systemd[1]: Started Session 1 of User alice.
benchexec # [    7.437958] systemd[977]: Starting Run user-specific NixOS activation...
benchexec # [    7.445329] systemd[977]: Created slice User Core Session Slice.
benchexec # [    7.448573] systemd[977]: Starting D-Bus User Message Bus...
benchexec # [    7.456623] systemd[977]: Started D-Bus User Message Bus.
benchexec # [    7.459028] dbus-daemon[988]: [session uid=1000 pid=988] Successfully activated service 'org.freedesktop.systemd1'
benchexec # [    7.463416] systemd[977]: Started /nix/store/gi9hyb9psxfngap6rp59z9avx0bw63gj-benchexec-3.18/bin/runexec --debug --read-only-dir / --hidden-dir /home --dir /tmp /nix/store/0k7la5q51v1rw2id0xfzy9266hk0sghp-test/bin/test.
benchexec # [    7.468638] systemd[977]: Finished Run user-specific NixOS activation.
benchexec # [    7.475580] systemd[977]: Reached target Main User Target.
benchexec # [    7.476543] systemd[977]: Startup finished in 151ms.
benchexec # [    7.831466] systemd[1]: run-u3.service: Deactivated successfully.
cleanup
kill machine (pid 8)
benchexec # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.11)
(finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File "/nix/store/n6zqh28rh2r2h42npr5drz616khdrjj2-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/n6zqh28rh2r2h42npr5drz616khdrjj2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 117, in main
    driver.run_tests()
  File "/nix/store/n6zqh28rh2r2h42npr5drz616khdrjj2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 147, in run_tests
    self.test_script()
  File "/nix/store/n6zqh28rh2r2h42npr5drz616khdrjj2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 143, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 3, in <module>
  File "/nix/store/n6zqh28rh2r2h42npr5drz616khdrjj2-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 614, in execute
    rc = int(self._next_newline_closed_block_from_shell().strip())
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: invalid literal for int() with base 10: 'echo ${PIPESTATUS[0]}'
kill vlan (pid 7)
</pre>
