From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Mon, 06 Nov 2023 04:17:47 +0000
Message-ID: <265521.c1794059343@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1794059343
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
doas bpftrace -v -e 'kretprobe:call_usermodehelper_setup { $i = (struct subprocess_info*) retval; print(str($i->path)); }'
INFO: node count: 13
Attaching 1 probe...

Program ID: 883

The verifier log: 
processed 60 insns (limit 1000000) max_states_per_insn 0 total_states 2 peak_states 2 mark_read 1

Attaching kretprobe:call_usermodehelper_setup
/run/current-system/sw/bin/request-key
```

```shell
/tmp/tmp.I3JXWXZFL3
❯ doas mount.cifs //rpi.lan/m2 ./mnt -o uid=hugh,guest,vers=3.1.1
mount error(2): No such file or directory
Refer to the mount.cifs(8) manual page (e.g. man mount.cifs) and kernel log messages (dmesg)

/tmp/tmp.I3JXWXZFL3
❯ doas mount.cifs //rpi.lan/m2 ./mnt -o uid=hugh,guest,vers=3.1.1
mount error(126): Required key not available
Refer to the mount.cifs(8) manual page (e.g. man mount.cifs) and kernel log messages (dmesg)
```

I think you're right there is some caching going on as the same mount invocation is giving different outputs when called in short succession.

```shell
shell ❯ doas bpftrace -v -e 'kprobe:kernel_execve { print(str(arg0)); join(arg1) }'
INFO: node count: 10
Attaching 1 probe...

Program ID: 889

The verifier log: 
processed 243 insns (limit 1000000) max_states_per_insn 0 total_states 20 peak_states 20 mark_read 19

Attaching kprobe:kernel_execve
/run/current-system/sw/bin/request-key
/run/current-system/sw/bin/request-key create 292630943 0 0 665432494 0 290382712
```
