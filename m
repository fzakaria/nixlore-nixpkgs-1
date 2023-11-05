From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Sun, 05 Nov 2023 15:13:37 +0000
Message-ID: <265521.c1793764905@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1793764905
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to help if you can guide me a little. 



```
sh-5.2# mount.cifs //rpi.lan/m2 ./mnt -o uid=hugh,guest,vers=3.1.1
mount error(126): Required key not available
```

```
doas bpftrace -e 'tracepoint:syscalls:sys_enter_openat /comm!="zsh" && comm!="git" && comm !="tokio-runtime-w"/ { printf("%s %s\n", comm, str(args.filename)); }'

mount.cifs /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/glibc-hwcaps/x86-64-v3/libc.so.6
mount.cifs /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/glibc-hwcaps/x86-64-v2/libc.so.6
mount.cifs /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
nsncd /etc/passwd
nsncd /run/systemd/machines/rpi.lan
nsncd /etc/hosts
systemd-journal /run/log/journal/ac095d27196d465898a6d153de36101b/system.journal
systemd-journal /run/log/journal/ac095d27196d465898a6d153de36101b/system.journal

```

```
doas find /run/systemd/machines                               
/run/systemd/machines
```

```
grep rpi.lan /etc/hosts
10:192.168.1.201 rpi.lan
```
