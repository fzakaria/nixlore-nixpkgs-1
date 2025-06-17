From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Tue, 17 Jun 2025 23:58:27 +0000
Message-ID: <417684.c2982150664@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982150664
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this helps...

```
Jun 18 09:56:42 brian systemd-coredump[2120]: Process 2119 (piper) of user 1001 terminated abnormally with signal 4/ILL, processing...
Jun 18 09:56:42 brian systemd[1]: Started Process Core Dump (PID 2120/UID 0).
Jun 18 09:56:43 brian systemd-timesyncd[506]: Contacted time server [2400:8907:e001:262::1:123]:123 (2.nixos.pool.ntp.org).
Jun 18 09:56:43 brian systemd-coredump[2121]: Resource limits disable core dumping for process 2119 (piper).
Jun 18 09:56:43 brian systemd-coredump[2121]: [🡕] Process 2119 (piper) of user 1001 terminated abnormally without generating a coredump.
Jun 18 09:56:43 brian systemd[1]: systemd-coredump@4-2120-0.service: Deactivated successfully.
```

```
[root@brian:~]# coredumpctl debug
           PID: 2139 (piper)
           UID: 1001 (robotica)
           GID: 992 (robotica)
        Signal: 4 (ILL)
     Timestamp: Wed 2025-06-18 09:57:37 AEST (2s ago)
  Command Line: /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper --model /nix/store/5d8x738x59dcss9h9agcn706bqzvnl1w-en_GB-alba-medium.onnx --config /nix/store/xcksfpr5d8qaf6vn3rvj0lrnbxhbffq7-en_GB-alba-medium.onnx.json --output_file /home/robotica/cache/cb848c39127becf1c3d889e510c68964.1.wav
    Executable: /nix/store/xi7ms9dzgvkxrgqi2ik385ygcb8j4lpq-piper-2023.11.14-2/bin/piper
 Control Group: /user.slice/user-0.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-0.slice
       Session: 2
     Owner UID: 0 (root)
       Boot ID: dcaddfd432914e0a9d3cb566c8a42a11
    Machine ID: 17bfa026ea3b4ddd8e90ce9f2c2d170b
      Hostname: brian
       Storage: none
       Message: Process 2139 (piper) of user 1001 terminated abnormally without generating a coredump.
```
