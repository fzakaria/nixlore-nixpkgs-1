From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20230831.00 -> 20250821.00
Date: Fri, 15 Mar 2024 11:52:16 +0000
Message-ID: <295843.r1938764084@nixpkgs.nixlore.dev>
In-Reply-To: <295843@nixpkgs.nixlore.dev>
References: <295843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295843#pullrequestreview-1938764084
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Warning: a test defined in passthru.tests did not pass

I ran the test, seems it wants to create a "user's file" now:
```
erver # [    7.120920] python[818]: 169.254.169.254 - - [15/Mar/2024 11:50:47] "GET /computeMetadata/v1/oslogin/users?username=mockuser_nixos_org HTTP/1.1" 200 -
server # [    7.121822] python[818]: b'{"loginProfiles": [{"name": "418156207295006328628", "posixAccounts": [{"primary": true, "username": "mockuser_nixos_org", "uid": "1009719690", "gid": "1009719690", "homeDirectory": "/home/mockuser_nixos_org", "operatingSystemType": "LINUX"}], "sshPublicKeys": {"fa80819b5035333b770ae3a7cf7f76ada71c2739e87419509064dc4106b91d48": {"key": "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBChdA2BmwcG49OrQN33f/sj+OHL5sJhwVl2Qim0vkUJQCry1zFpKTa9ZcDMiWaEhoAR6FGoaGI04ff7CS+1yybQ= snakeoil", "expirationTimeUsec": "1710504047142682.8", "fingerprint": "fa80819b5035333b770ae3a7cf7f76ada71c2739e87419509064dc4106b91d48"}}}]}'
server # [    7.124899] python[818]: 169.254.169.254 - - [15/Mar/2024 11:50:47] "GET /computeMetadata/v1/oslogin/groups?email=418156207295006328628 HTTP/1.1" 200 -
server # [    7.126366] python[818]: b'{"posixGroups": [{"name": "demo", "gid": 4294967295}]}'
server # [    7.140469] python[818]: 169.254.169.254 - - [15/Mar/2024 11:50:47] "GET /computeMetadata/v1/oslogin/users?username=mockuser_nixos_org HTTP/1.1" 200 -
server # [    7.141320] python[818]: b'{"loginProfiles": [{"name": "418156207295006328628", "posixAccounts": [{"primary": true, "username": "mockuser_nixos_org", "uid": "1009719690", "gid": "1009719690", "homeDirectory": "/home/mockuser_nixos_org", "operatingSystemType": "LINUX"}], "sshPublicKeys": {"fa80819b5035333b770ae3a7cf7f76ada71c2739e87419509064dc4106b91d48": {"key": "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBChdA2BmwcG49OrQN33f/sj+OHL5sJhwVl2Qim0vkUJQCry1zFpKTa9ZcDMiWaEhoAR6FGoaGI04ff7CS+1yybQ= snakeoil", "expirationTimeUsec": "1710504047169117.8", "fingerprint": "fa80819b5035333b770ae3a7cf7f76ada71c2739e87419509064dc4106b91d48"}}}]}'
server # [    7.145557] python[818]: 169.254.169.254 - - [15/Mar/2024 11:50:47] "GET /computeMetadata/v1/oslogin/authorize?email=418156207295006328628&policy=login HTTP/1.1" 200 -
server # [    7.146416] python[818]: b'{"success": true}'
server # [    7.146902] sshd[925]: google_authorized_keys: Failed to create user's file.
client # mockuser_nixos_org@server: Permission denied (publickey).
client: output: 
cleanup
kill machine (pid 9)
server # [    7.201066] sshd[923]: Connection closed by authenticating user mockuser_nixos_org 192.168.1.1 port 49270 [preauth]
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/bin/python3.11)
kill machine (pid 29)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
    self.test_script()
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 31, in <module>
  File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `ssh mockuser_nixos_org@server 'true'` failed (exit code 255)
kill vlan (pid 7)
error: builder for '/nix/store/48w4r9x1bwpfirmbcz2ss6v4h3fqp3jy-vm-test-run-google-oslogin.drv' failed with exit code 1;
       last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
       >     self.test_script()
       >   File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 31, in <module>
       >   File "/nix/store/1nvy97rv9vcc9fz51yf4m6n1xn1pz43a-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `ssh mockuser_nixos_org@server 'true'` failed (exit code 255)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/48w4r9x1bwpfirmbcz2ss6v4h3fqp3jy-vm-test-run-google-oslogin.drv'.
```
This needs to be fixed/patched before the PR can be merged. It's still working before this PR.
